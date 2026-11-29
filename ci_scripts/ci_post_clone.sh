#!/bin/sh
# Restore binary assets (stored as base64 text in ci-assets/)
set -e
cd "$CI_PRIMARY_REPOSITORY_PATH"
restore() { base64 -D -i "$1" -o "$2"; echo "Restored $2"; }
restore "ci-assets/AppIcon-512@2x.png.b64" "ios/App/App/Assets.xcassets/AppIcon.appiconset/AppIcon-512@2x.png"
restore "ci-assets/splash-2732x2732.png.b64" "ios/App/App/Assets.xcassets/Splash.imageset/splash-2732x2732.png"
restore "ci-assets/splash-2732x2732-1.png.b64" "ios/App/App/Assets.xcassets/Splash.imageset/splash-2732x2732-1.png"
restore "ci-assets/splash-2732x2732-2.png.b64" "ios/App/App/Assets.xcassets/Splash.imageset/splash-2732x2732-2.png"
mkdir -p www/img/stamps
restore "ci-assets/www/char.png.b64" "www/img/char.png"
for f in ci-assets/www/stamps/*.b64; do
  name=$(basename "$f" .b64)
  restore "$f" "www/img/stamps/$name"
done
echo "Binary assets restored."
