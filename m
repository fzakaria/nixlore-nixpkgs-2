From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages_5.chicken: fix cross-compilation
Date: Tue, 09 Nov 2021 13:47:07 +0000
Message-ID: <145194.patch.ee28fba41dad@nixpkgs.nixlore.dev>
In-Reply-To: <145194@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194/commits/ee28fba41dad97e444a4c30d1298f46f545fe794
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/chicken/5/chicken.nix           | 51 ++++++++++---------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
index 136140359f0a..678bc0496dda 100644
--- a/pkgs/development/compilers/chicken/5/chicken.nix
+++ b/pkgs/development/compilers/chicken/5/chicken.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, darwin, bootstrap-chicken ? null }:
+{ lib, stdenv, fetchurl, makeWrapper, targetPlatform, hostPlatform, darwin, bootstrap-chicken }:
 
 let
   platform = with stdenv;
@@ -19,43 +19,45 @@ stdenv.mkDerivation rec {
     sha256 = "1yl0hxm9cirgcp8jgxp6vv29lpswfvaw3zfkh6rsj0vkrv44k4c1";
   };
 
-  setupHook = lib.optional (bootstrap-chicken != null) ./setup-hook.sh;
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = lib.optionals (bootstrap-chicken != null) [
+    bootstrap-chicken
+  ];
 
   # -fno-strict-overflow is not a supported argument in clang on darwin
-  hardeningDisable = lib.optionals stdenv.isDarwin ["strictoverflow"];
+  hardeningDisable = lib.optionals stdenv.isDarwin [ "strictoverflow" ];
 
   makeFlags = [
-    "PLATFORM=${platform}" "PREFIX=$(out)"
-  ] ++ (lib.optionals stdenv.isDarwin [
-    "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
+    "PLATFORM=${platform}"
+    "PREFIX=$(out)"
+    "HOSTSYSTEM=${hostPlatform.config}"
+    "TARGETSYSTEM=${targetPlatform.config}"
+    "LIBRARIAN=$(AR)"
     "C_COMPILER=$(CC)"
-  ]);
+    "CXX_COMPILER=$(CXX)"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
+  ];
 
-  buildInputs = [
-    makeWrapper
-  ] ++ (lib.optionals (bootstrap-chicken != null) [
-    bootstrap-chicken
-  ]);
+  doCheck = true;
+
+  postCheck = ''
+    ./csi -R chicken.pathname -R chicken.platform \
+       -p "(assert (equal? \"${toString binaryVersion}\" (pathname-file (car (repository-path)))))"
+  '';
 
   postInstall = ''
-    for f in $out/bin/*
-    do
+    for f in $out/bin/*; do
       wrapProgram $f \
         --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}
     done
   '';
 
-  doCheck = true;
-  postCheck = ''
-    ./csi -R chicken.pathname -R chicken.platform \
-       -p "(assert (equal? \"${toString binaryVersion}\" (pathname-file (car (repository-path)))))"
-  '';
+  setupHook = lib.optional (bootstrap-chicken != null) ./setup-hook.sh;
 
-  meta = {
+  meta = with lib; {
     homepage = "https://call-cc.org/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ corngood ];
-    platforms = lib.platforms.unix;
     description = "A portable compiler for the Scheme programming language";
     longDescription = ''
       CHICKEN is a compiler for the Scheme programming language.
@@ -64,5 +66,8 @@ stdenv.mkDerivation rec {
       enhancements and extensions. CHICKEN runs on Linux, macOS,
       Windows, and many Unix flavours.
     '';
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ corngood ];
   };
 }
