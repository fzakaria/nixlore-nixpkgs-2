From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme: unstable-2021-02-14 -> unstable-2021-11-05
Date: Thu, 12 May 2022 15:36:56 +0000
Message-ID: <172715.patch.8e45ee9e4aeb@nixpkgs.nixlore.dev>
In-Reply-To: <172715@nixpkgs.nixlore.dev>
References: <172715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172715/commits/8e45ee9e4aebaebc27586ba58d17cf3dd975545e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/acme/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/acme/default.nix b/pkgs/development/compilers/acme/default.nix
index cebcbf3b2fa5..9aadbd2459bf 100644
--- a/pkgs/development/compilers/acme/default.nix
+++ b/pkgs/development/compilers/acme/default.nix
@@ -2,23 +2,25 @@
 
 stdenv.mkDerivation rec {
   pname = "acme";
-  version = "unstable-2021-02-14";
+  version = "unstable-2021-11-05";
 
   src = fetchsvn {
     url = "svn://svn.code.sf.net/p/acme-crossass/code-0/trunk";
-    rev = "319";
-    sha256 = "sha256-VifIQ+UEVMKJ+cNS+Xxusazinr5Cgu1lmGuhqj/5Mpk=";
+    rev = "323";
+    sha256 = "1dzvip90yf1wg0fhfghn96dwrhg289d06b624px9a2wwy3vp5ryg";
   };
 
   sourceRoot = "code-0-r${src.rev}/src";
 
-  makeFlags = [ "BINDIR=$(out)/bin" ];
-
   postPatch = ''
     substituteInPlace Makefile \
       --replace "= gcc" "?= gcc"
   '';
 
+  enableParallelBuilding = true;
+
+  makeFlags = [ "BINDIR=$(out)/bin" ];
+
   meta = with lib; {
     description = "A multi-platform cross assembler for 6502/6510/65816 CPUs";
     homepage = "https://sourceforge.net/projects/acme-crossass/";
