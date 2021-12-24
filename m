From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghidra: Fix build on darwin
Date: Fri, 24 Dec 2021 16:29:00 +0000
Message-ID: <152021.patch.cc4ee8d27d0f@nixpkgs.nixlore.dev>
In-Reply-To: <152021@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021/commits/cc4ee8d27d0fa9171cd4f3be2be429d6945384ec
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index f92ccce2f7ef..77a8542ec4a7 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -11,6 +11,8 @@
 , makeDesktopItem
 , autoPatchelfHook
 , icoutils
+, xcbuild
+, libredirect
 }:
 
 let
@@ -40,7 +42,7 @@ let
     pname = "${pname}-deps";
     inherit version src;
 
-    nativeBuildInputs = [ gradle perl ];
+    nativeBuildInputs = [ gradle perl ] ++ lib.optional stdenv.isDarwin xcbuild;
     buildPhase = ''
     cat >>build.gradle <<HERE
 task resolveDependencies {
@@ -101,11 +103,26 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     gradle unzip makeWrapper icoutils
-  ];
+  ] ++ lib.optional stdenv.isDarwin xcbuild;
 
   dontStrip = true;
 
-  buildPhase = ''
+  buildPhase = (lib.optionalString stdenv.isDarwin ''
+    export HOME=$(mktemp -d)
+
+    # construct a dummy /etc/passwd file - something attempts to determine
+    # the user's "real" home using this
+    DUMMY_PASSWD=$(realpath ../dummy-passwd)
+    cat > $DUMMY_PASSWD <<EOF
+    $(whoami)::$(id -u):$(id -g)::$HOME:$SHELL
+    EOF
+
+    export NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
+    export DYLD_INSERT_LIBRARIES=${libredirect}/lib/libredirect.dylib
+  '') + ''
+
+    export GRADLE_USER_HOME=$(mktemp -d)
+
     ln -s ${fixedDeps}/dependencies dependencies
 
     sed -ie "s#mavenLocal()#mavenLocal(); maven { url '${fixedDeps}/maven' }#g" build.gradle
