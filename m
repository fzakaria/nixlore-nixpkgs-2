From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sony-headphones-client: add updateScript
Date: Mon, 14 Feb 2022 16:40:56 +0000
Message-ID: <160007.patch.5d3f453412d6@nixpkgs.nixlore.dev>
In-Reply-To: <160007@nixpkgs.nixlore.dev>
References: <160007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160007/commits/5d3f453412d68904cbe375b4837c8b30041ab578
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sony-headphones-client/default.nix | 2 ++
 pkgs/applications/audio/sony-headphones-client/update.sh   | 7 +++++++
 2 files changed, 9 insertions(+)
 create mode 100755 pkgs/applications/audio/sony-headphones-client/update.sh

diff --git a/pkgs/applications/audio/sony-headphones-client/default.nix b/pkgs/applications/audio/sony-headphones-client/default.nix
index 976c4ab5702c..bb2cac8d93e4 100644
--- a/pkgs/applications/audio/sony-headphones-client/default.nix
+++ b/pkgs/applications/audio/sony-headphones-client/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   desktopItems = [ (makeDesktopItem {
     name = "SonyHeadphonesClient";
     exec = "SonyHeadphonesClient";
diff --git a/pkgs/applications/audio/sony-headphones-client/update.sh b/pkgs/applications/audio/sony-headphones-client/update.sh
new file mode 100755
index 000000000000..e92fdb1ba11a
--- /dev/null
+++ b/pkgs/applications/audio/sony-headphones-client/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+latestTag=$(curl https://api.github.com/repos/Plutoberth/SonyHeadphonesClient/tags | jq -r '.[] | .name' | sort --version-sort | tail -1)
+version="$(expr $latestTag : 'v\(.*\)')"
+
+update-source-version sony-headphones-client "$version"
