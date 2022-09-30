From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dale: 20181024 -> unstable-2022-04-11
Date: Fri, 30 Sep 2022 08:41:42 +0000
Message-ID: <193664.patch.7ee82e710f59@nixpkgs.nixlore.dev>
In-Reply-To: <193664@nixpkgs.nixlore.dev>
References: <193664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193664/commits/7ee82e710f592a4cbed77d81f128eb52350f2aba
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dale/default.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/dale/default.nix b/pkgs/development/compilers/dale/default.nix
index 0e4baf3ce57e..e0bcf865bccf 100644
--- a/pkgs/development/compilers/dale/default.nix
+++ b/pkgs/development/compilers/dale/default.nix
@@ -1,30 +1,29 @@
-{ lib, stdenv
+{ lib
 , fetchFromGitHub
 , cmake
 , pkg-config
+, llvmPackages_13
 , libffi
-, llvm_6
 , doCheck ? false
 , perl
 }:
 
-stdenv.mkDerivation {
+llvmPackages_13.stdenv.mkDerivation rec {
   pname = "dale";
-  version = "20181024";
+  version = "unstable-2022-04-11";
 
   src = fetchFromGitHub {
     owner = "tomhrr";
     repo = "dale";
-    rev = "f5db8b486f4e7c423fc25941a8315f1209bc0e54";
-    sha256 = "0v4ajrzrqvf279kd7wsd9flrpsav57lzxlwwimk9vnfwh7xpzf9v";
+    rev = "7386ef2d8912c60c6fb157a1e5cd772e15eaf658";
+    sha256 = "sha256-LNWqrFuEjtL7zuPTBfe4qQWr8IrT/ldQWSeDTK3Wqmo=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config llvm_6.dev ];
-  buildInputs = [ libffi llvm_6 ];
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ libffi llvmPackages_13.llvm ];
 
   inherit doCheck;
   checkInputs = [ perl ];
-
   checkTarget = "tests";
 
   meta = with lib; {
@@ -36,8 +35,5 @@ stdenv.mkDerivation {
     homepage = "https://github.com/tomhrr/dale";
     license = licenses.bsd3;
     maintainers = with maintainers; [ amiloradovsky ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
-    # failed on Darwin: linker couldn't find the FFI lib
-    # failed on AArch64: because LLVM 3.5 is failed there
   };
 }
