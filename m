From: =?utf-8?q?Albin_Otterh=C3=A4ll?= <dev@a12l.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lldb: add support for Lua bindings in LLDB-git
Date: Mon, 12 Sep 2022 10:28:26 +0000
Message-ID: <190908.patch.f0938ab85f45@nixpkgs.nixlore.dev>
In-Reply-To: <190908@nixpkgs.nixlore.dev>
References: <190908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190908/commits/f0938ab85f45f45feea9e85156644ad574305256
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/git/lldb/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/git/lldb/default.nix b/pkgs/development/compilers/llvm/git/lldb/default.nix
index a2c68b224775..6e6fe5cf0671 100644
--- a/pkgs/development/compilers/llvm/git/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/git/lldb/default.nix
@@ -21,6 +21,7 @@
 , lit
 , makeWrapper
 , enableManpages ? false
+, lua5_3
 }:
 
 stdenv.mkDerivation (rec {
@@ -48,7 +49,7 @@ stdenv.mkDerivation (rec {
   outputs = [ "out" "lib" "dev" ];
 
   nativeBuildInputs = [
-    cmake python3 which swig lit makeWrapper
+    cmake python3 which swig lit makeWrapper lua5_3
   ] ++ lib.optionals enableManpages [
     python3.pkgs.sphinx python3.pkgs.recommonmark
   ];
