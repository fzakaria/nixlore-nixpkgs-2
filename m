From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss: rename and remove -bin
Date: Tue, 04 Jul 2023 23:04:21 +0000
Message-ID: <241570.patch.b7a15cbc2bcb@nixpkgs.nixlore.dev>
In-Reply-To: <241570@nixpkgs.nixlore.dev>
References: <241570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241570/commits/b7a15cbc2bcb27d827ce4325dbbf49de49dd9197
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tailwindcss/default.nix | 8 ++++----
 pkgs/development/tools/tailwindcss/update.sh   | 6 +++---
 pkgs/top-level/all-packages.nix                | 2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
index d9faf7de900f..8084279deb85 100644
--- a/pkgs/development/tools/tailwindcss/default.nix
+++ b/pkgs/development/tools/tailwindcss/default.nix
@@ -2,12 +2,12 @@
 , fetchurl
 , stdenv
 , runCommand
-, tailwindcss-bin
+, tailwindcss
 ,
 }:
 let
   inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "tailwindcss-bin has not been packaged for ${system} yet.";
+  throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
 
   plat = {
     aarch64-darwin = "macos-arm64";
@@ -26,7 +26,7 @@ let
   }.${system} or throwSystem;
 in
 stdenv.mkDerivation rec {
-  pname = "tailwindcss-bin";
+  pname = "tailwindcss";
   version = "3.3.2";
 
   src = fetchurl {
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
-    ${tailwindcss-bin}/bin/tailwindcss --help > $out
+    ${tailwindcss}/bin/tailwindcss --help > $out
   '';
   passthru.updateScript = ./update.sh;
 
diff --git a/pkgs/development/tools/tailwindcss/update.sh b/pkgs/development/tools/tailwindcss/update.sh
index 43951b5ec224..b3a9ccf37819 100755
--- a/pkgs/development/tools/tailwindcss/update.sh
+++ b/pkgs/development/tools/tailwindcss/update.sh
@@ -4,19 +4,19 @@ set -eou pipefail
 
 ROOT="$(dirname "$(readlink -f "$0")")"
 
-CURRENT_VERSION=$(nix-instantiate --eval --strict --json -A tailwindcss-bin.version . | jq -r .)
+CURRENT_VERSION=$(nix-instantiate --eval --strict --json -A tailwindcss.version . | jq -r .)
 LATEST_VERSION=$(curl --fail --silent https://api.github.com/repos/tailwindlabs/tailwindcss/releases/latest | jq --raw-output .tag_name | sed 's/v//')
 sed -i "s/version = \".*\"/version = \"${LATEST_VERSION}\"/" "$ROOT/default.nix"
 
 if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ]; then
-    echo "tailwindcss-bin already at latest version $CURRENT_VERSION, exiting"
+    echo "tailwindcss already at latest version $CURRENT_VERSION, exiting"
     exit 0
 fi
 
 function updatePlatform() {
     NIXPLAT=$1
     TAILWINDPLAT=$2
-    echo "Updating tailwindcss-bin for $NIXPLAT"
+    echo "Updating tailwindcss for $NIXPLAT"
 
     URL="https://github.com/tailwindlabs/tailwindcss/releases/download/v${LATEST_VERSION}/tailwindcss-${TAILWINDPLAT}"
     HASH=$(nix hash to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0aec43e4ea33..d98442ef1e3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1815,7 +1815,7 @@ with pkgs;
 
   systeroid = callPackage ../tools/system/systeroid { };
 
-  tailwindcss-bin = callPackage ../development/tools/tailwindcss { };
+  tailwindcss = callPackage ../development/tools/tailwindcss { };
 
   tauon = callPackage ../applications/audio/tauon { };
 
