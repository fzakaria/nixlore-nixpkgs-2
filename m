From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/74] mysocketw: fix path in pkg-config file
Date: Sun, 17 Jul 2022 18:47:44 +0000
Message-ID: <181875.patch.3e6abe1c777f@nixpkgs.nixlore.dev>
In-Reply-To: <181875@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875/commits/3e6abe1c777ff92888478aa7d31c81f91fabca44
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/mysocketw/default.nix           | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/libraries/mysocketw/default.nix b/pkgs/development/libraries/mysocketw/default.nix
index 32987d649922..5ee10c854a55 100644
--- a/pkgs/development/libraries/mysocketw/default.nix
+++ b/pkgs/development/libraries/mysocketw/default.nix
@@ -1,10 +1,20 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
+, fetchurl
 , openssl
 , cmake
 }:
 
+let
+
+  joinpaths-src = fetchurl {
+    url = "https://github.com/AnotherFoxGuy/CMakeCM/raw/afe41f4536ae21f6f11f83e8c0b8b8c450ef1332/modules/JoinPaths.cmake";
+    hash = "sha256-eUsNj6YqO3mMffEtUBFFgNGkeiNL+2tNgwkutkam7MQ=";
+  };
+
+in
 stdenv.mkDerivation rec {
   pname = "mysocketw";
   version = "3.11.0";
@@ -16,6 +26,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-mpfhmKE2l59BllkOjmURIfl17lAakXpmGh2x9SFSaAo=";
   };
 
+  patches = [
+    # in master post 3.11.0, see https://github.com/RigsOfRods/socketw/issues/16
+    (fetchpatch {
+      name = "fix-pkg-config.patch";
+      url = "https://github.com/RigsOfRods/socketw/commit/17cad062c3673bd0da74a2fecadb01dbf9813a07.patch";
+      sha256 = "01b019gfm01g0r1548cizrf7mqigsda8jnrzhg8dhi9c49nfw1bp";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
@@ -24,6 +43,12 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  postUnpack = ''(
+    mkdir -p source/build/_cmcm-modules/resolved && cd $_
+    cp ${joinpaths-src} JoinPaths.cmake
+    printf %s 'https://AnotherFoxGuy.com/CMakeCM::modules/JoinPaths.cmake.1' > JoinPaths.cmake.whence
+  )'';
+
   postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace src/Makefile \
         --replace -Wl,-soname, -Wl,-install_name,$out/lib/
