From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang: 1.3.3 -> 1.3.4
Date: Fri, 05 May 2023 21:36:54 +0000
Message-ID: <230204.patch.090af8c1cd9c@nixpkgs.nixlore.dev>
In-Reply-To: <230204@nixpkgs.nixlore.dev>
References: <230204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230204/commits/090af8c1cd9cb2b6fef3ff6cfc9873d473b02e11
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ariang/default.nix          | 10 ++++------
 pkgs/servers/ariang/node-composition.nix |  2 +-
 pkgs/servers/ariang/node-deps.nix        |  4 ++--
 pkgs/servers/ariang/update.sh            |  8 +++-----
 4 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/ariang/default.nix b/pkgs/servers/ariang/default.nix
index c604bfe95307..4cca1f4f8e71 100644
--- a/pkgs/servers/ariang/default.nix
+++ b/pkgs/servers/ariang/default.nix
@@ -1,19 +1,19 @@
-{ lib
+{ lib ? pkgs.lib
 , stdenv
 , pkgs
 , fetchFromGitHub
-, nodejs ? pkgs.nodejs_14
+, nodejs ? pkgs.nodejs_18
 }:
 
 stdenv.mkDerivation rec {
   pname = "ariang";
-  version = "1.3.3";
+  version = "1.3.4";
 
   src = fetchFromGitHub {
     owner = "mayswind";
     repo = "AriaNg";
     rev = version;
-    hash = "sha256-kh2XdsrZhR0i+vUhTrzXu5z5Ahv9otNEEjqlCUnVmqE=";
+    hash = "sha256-jprx1JIh+Q0Cv2NkLj9dMnGr+nR/0T08N02gXGknC1Q=";
   };
 
   buildPhase =
@@ -57,5 +57,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
   };
 }
-
-
diff --git a/pkgs/servers/ariang/node-composition.nix b/pkgs/servers/ariang/node-composition.nix
index 68f9f64e6cf3..c9f115c87bc8 100644
--- a/pkgs/servers/ariang/node-composition.nix
+++ b/pkgs/servers/ariang/node-composition.nix
@@ -2,7 +2,7 @@
 
 {pkgs ? import <nixpkgs> {
     inherit system;
-  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_14"}:
+  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-18_x"}:
 
 let
   nodeEnv = import ../../development/node-packages/node-env.nix {
diff --git a/pkgs/servers/ariang/node-deps.nix b/pkgs/servers/ariang/node-deps.nix
index 58d5b1f8ca46..9dd1b63bf160 100644
--- a/pkgs/servers/ariang/node-deps.nix
+++ b/pkgs/servers/ariang/node-deps.nix
@@ -8874,8 +8874,8 @@ let
   args = {
     name = "ariang";
     packageName = "ariang";
-    version = "1.3.3";
-    src = ../../../../../../../../nix/store/3pp4ryp6vbl4bgx2g5qzqjwfzs689v1k-source;
+    version = "1.3.4";
+    src = ../../../../../../../../nix/store/rhbjvs607bgp8gcyp2czg18r5ygwjpl6-source;
     dependencies = [
       (sources."@gulp-sourcemaps/identity-map-2.0.1" // {
         dependencies = [
diff --git a/pkgs/servers/ariang/update.sh b/pkgs/servers/ariang/update.sh
index 8a47163b8118..b3920e3409af 100755
--- a/pkgs/servers/ariang/update.sh
+++ b/pkgs/servers/ariang/update.sh
@@ -11,21 +11,19 @@ if [[ "$currentVersion" == "$latestVersion" ]]; then
   exit 0
 fi
 
-update-source-version ariang 0 0000000000000000000000000000000000000000000000000000000000000000
+update-source-version ariang 0 sha256-0000000000000000000000000000000000000000000=
 update-source-version ariang "$latestVersion"
 
 # use patched source
 store_src="$(nix-build . -A ariang.src --no-out-link)"
-echo $store_src
 
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
 node2nix \
-  --nodejs-14 \
+  --nodejs-18 \
   --development \
   --node-env ../../development/node-packages/node-env.nix \
   --output ./node-deps.nix \
   --input "$store_src/package.json" \
   --lock "$store_src/package-lock.json" \
-  --composition ./node-composition.nix \
-  ;
+  --composition ./node-composition.nix
