From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] emscripten: fix node modules
Date: Fri, 28 Aug 2020 18:51:17 +0000
Message-ID: <96555.patch.3f30e70d294b@nixpkgs.nixlore.dev>
In-Reply-To: <96555@nixpkgs.nixlore.dev>
References: <96555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96555/commits/3f30e70d294b95acd20090b50534e7568d6b3527
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten/default.nix  | 1 +
 pkgs/development/compilers/emscripten/package.json | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 0214177a5bcc..dacf09371544 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
   nodeModules = mkYarnModules {
     name = "emscripten-node-modules-${version}";
     inherit pname version;
+    # it is vitally important the the package.json has name and version fields
     packageJSON = ./package.json;
     yarnLock = ./yarn.lock;
     yarnNix = ./yarn.nix;
diff --git a/pkgs/development/compilers/emscripten/package.json b/pkgs/development/compilers/emscripten/package.json
index fa0feeace0c9..039d215efcd7 100644
--- a/pkgs/development/compilers/emscripten/package.json
+++ b/pkgs/development/compilers/emscripten/package.json
@@ -1,4 +1,6 @@
 {
+  "name": "emscripten",
+  "version": "2.0.1",
   "private": true,
   "devDependencies": {
     "ws": "~0.4.28"
