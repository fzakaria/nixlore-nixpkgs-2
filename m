From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages: add update script
Date: Tue, 19 Jul 2022 19:31:52 +0000
Message-ID: <182128.patch.e18919219332@nixpkgs.nixlore.dev>
In-Reply-To: <182128@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128/commits/e18919219332e6026e9ec8137e7b71a9c95988b0
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/android-studio/common.nix         | 13 +++-
 .../editors/android-studio/update.sh          | 70 +++++++++++++++++++
 2 files changed, 80 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/applications/editors/android-studio/update.sh

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 26dded34fefd..789342edd110 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -49,11 +49,11 @@
 , unzip
 , usbutils
 , which
-, runCommand
 , xkeyboard_config
 , zlib
 , makeDesktopItem
 , tiling_wm # if we are using a tiling wm, need to set _JAVA_AWT_WM_NONREPARENTING in wrapper
+, runCommandLocal
 }:
 
 let
@@ -184,14 +184,14 @@ let
       ncurses5
 
       # Flutter can only search for certs Fedora-way.
-      (runCommand "fedoracert" {}
+      (runCommandLocal "fedoracert" {}
         ''
         mkdir -p $out/etc/pki/tls/
         ln -s ${cacert}/etc/ssl/certs $out/etc/pki/tls/certs
         '')
     ];
   };
-in runCommand
+in runCommandLocal
   drvName
   {
     startScript = ''
@@ -201,7 +201,14 @@ in runCommand
     preferLocalBuild = true;
     allowSubstitutes = false;
     passthru = {
+      inherit version;
       unwrapped = androidStudio;
+      updateScript = runCommandLocal "update-android-studio-${channel}" {
+        src = ./update.sh;
+        nativeBuildInputs = [ makeWrapper ];
+      } ''
+        makeWrapper $src $out --add-flags "${channel}"
+      '';
     };
     meta = with lib; {
       description = "The Official IDE for Android (${channel} channel)";
diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
new file mode 100755
index 000000000000..b443ba164adb
--- /dev/null
+++ b/pkgs/applications/editors/android-studio/update.sh
@@ -0,0 +1,70 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p python3Packages.yq nix-prefetch-scripts
+
+set -euo pipefail
+
+DEFAULT_NIX="$(realpath "./pkgs/applications/editors/android-studio/default.nix")"
+RELEASES_XML="$(curl -v --silent https://raw.githubusercontent.com/JetBrains/intellij-sdk-docs/main/topics/_generated/android_studio_releases.xml 2>/dev/null)"
+
+# Available channels: Release/Patch (stable), Beta, Canary
+getLatest() {
+    local attribute="$1"
+    local channel="$2"
+    [[ "$channel" = "stable" ]] && channel="release" # Our naming convention is different
+    local result="$(echo "$RELEASES_XML" \
+        | xq -r ".[].item[] | select(.channel == \"${channel^}\") | .${attribute}" \
+        | sort --version-sort \
+        | tail -n 1)"
+
+    if [[ -n "$result" ]]; then
+        echo "$result"
+    else
+        echo "could not find the latest $attribute for $channel"
+        exit 1
+    fi
+}
+
+updateChannel() {
+    local channel="$1"
+    local latestVersion="$(getLatest "version" "$channel")"
+    if [[ "$channel" = "stable" ]]; then
+        # Sometimes the latest stable version is published under the `patch` channel instead of `release`,
+        # so we need to check if the latest version of the release channel isnt older than the patch channel
+        local latestPatchVersion="$(getLatest "version" "patch")"
+        if [[ "$(nix eval --expr "with import ./default.nix {}; lib.versionOlder \"${latestVersion}\" \"${latestPatchVersion}\"" --impure)" = "true" ]]; then
+            latestVersion="$latestPatchVersion"
+        fi
+    fi
+
+    local localVersion="$(nix eval --raw --file . androidStudioPackages."${channel}".version)"
+    if [[ "${latestVersion}" == "${localVersion}" ]]; then
+        echo "$channel is already up to date!"
+        return 0
+    fi
+    echo "updating $channel from $localVersion to $latestVersion"
+
+    local latestHash="$(nix-prefetch-url --quiet "https://dl.google.com/dl/android/studio/ide-zips/${latestVersion}/android-studio-${latestVersion}-linux.tar.gz")"
+    local localHash="$(nix eval --raw --file . androidStudioPackages."${channel}".unwrapped.src.drvAttrs.outputHash)"
+    sed -i "s/${localHash}/${latestHash}/g" "${DEFAULT_NIX}"
+
+    # Match the formatting of default.nix: `version = "2021.3.1.14"; # "Android Studio Dolphin (2021.3.1) Beta 5"`
+    local versionString="${latestVersion}\"; # \"$(getLatest "name" "${channel}")\""
+    sed -i "s/${localVersion}.*/${versionString}/g" "${DEFAULT_NIX}"
+    echo "updated ${channel} to ${latestVersion}"
+}
+
+if (( $# == 0 )); then
+    for channel in "beta" "canary" "stable"; do
+        updateChannel "$channel"
+    done
+else
+    while (( "$#" )); do
+        case "$1" in
+            beta|canary|stable)
+                updateChannel "$1" ;;
+            *)
+                echo "unknown channel: $1" && exit 1 ;;
+        esac
+        shift 1
+    done
+fi
