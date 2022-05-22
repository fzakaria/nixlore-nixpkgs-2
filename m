From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dale: 20181024 -> 0.3
Date: Sun, 22 May 2022 23:25:50 +0000
Message-ID: <174059.patch.433abd5e6b3c@nixpkgs.nixlore.dev>
In-Reply-To: <174059@nixpkgs.nixlore.dev>
References: <174059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174059/commits/433abd5e6b3c0c64b983dfb64f7cf59111d0f5cc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dale/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/dale/default.nix b/pkgs/development/compilers/dale/default.nix
index bf02d623e525..8fd851908bc6 100644
--- a/pkgs/development/compilers/dale/default.nix
+++ b/pkgs/development/compilers/dale/default.nix
@@ -3,24 +3,24 @@
 , cmake
 , pkg-config
 , libffi
-, llvm_6
+, llvm_10
 , doCheck ? false
 , perl
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "dale";
-  version = "20181024";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "tomhrr";
     repo = "dale";
-    rev = "f5db8b486f4e7c423fc25941a8315f1209bc0e54";
-    sha256 = "0v4ajrzrqvf279kd7wsd9flrpsav57lzxlwwimk9vnfwh7xpzf9v";
+    rev = version;
+    sha256 = "sha256-sFAbJf8LIEj8WXONgE/9t/+woJ6SkbN++xIqqAyDpa4=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config llvm_6.dev ];
-  buildInputs = [ libffi llvm_6 ];
+  nativeBuildInputs = [ cmake pkg-config llvm_10.dev ];
+  buildInputs = [ libffi llvm_10 ];
 
   inherit doCheck;
   checkInputs = [ perl ];
