From: "Hugo Landau" <hlandau@devever.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: fix cross-compile support
Date: Mon, 30 Nov 2020 19:04:03 +0000
Message-ID: <105478.patch.0c5fa7d711ae@nixpkgs.nixlore.dev>
In-Reply-To: <105478@nixpkgs.nixlore.dev>
References: <105478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105478/commits/0c5fa7d711ae4aedb406f40857dbb4368bf1c5c7
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/96336
---
 pkgs/development/libraries/boost/cross.patch | 13 +++++++++++++
 pkgs/development/libraries/boost/generic.nix |  3 ++-
 2 files changed, 15 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/boost/cross.patch

diff --git a/pkgs/development/libraries/boost/cross.patch b/pkgs/development/libraries/boost/cross.patch
new file mode 100644
index 000000000000..f7f21af766c0
--- /dev/null
+++ b/pkgs/development/libraries/boost/cross.patch
@@ -0,0 +1,13 @@
+diff --git a/bootstrap.sh b/bootstrap.sh
+index ca0b08d58..5d4105ffe 100755
+--- a/bootstrap.sh
++++ b/bootstrap.sh
+@@ -223,7 +223,7 @@ rm -f config.log
+ if test "x$BJAM" = x; then
+   $ECHO -n "Building Boost.Build engine with toolset $TOOLSET... "
+   pwd=`pwd`
+-  (cd "$my_dir/tools/build/src/engine" && ./build.sh "$TOOLSET") > bootstrap.log 2>&1
++  (cd "$my_dir/tools/build/src/engine" && CXX="$CXX_FOR_BUILD" ./build.sh "$TOOLSET") > bootstrap.log 2>&1
+   if [ $? -ne 0 ]; then
+       echo
+       echo "Failed to build Boost.Build build engine" 
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index a195a2c7bb98..406e2cd51030 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -114,7 +114,8 @@ stdenv.mkDerivation {
     then ./darwin-1.55-no-system-python.patch
     else ./darwin-no-system-python.patch)
   ++ optional (and (versionAtLeast version "1.70") (!versionAtLeast version "1.73")) ./cmake-paths.patch
-  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch;
+  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch
+  ++ optional (stdenv.hostPlatform != stdenv.buildPlatform) ./cross.patch;
 
   meta = {
     homepage = "http://boost.org/";
