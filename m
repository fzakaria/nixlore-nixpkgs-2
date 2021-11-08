From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docs
Date: Mon, 08 Nov 2021 04:49:05 +0000
Message-ID: <145031.patch.c0b7413939fc@nixpkgs.nixlore.dev>
In-Reply-To: <145031@nixpkgs.nixlore.dev>
References: <145031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145031/commits/c0b7413939fc8b77a03f554c4a8335bd1021e742
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/7zz/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
index 3aa9390eaeab..8eb57e949286 100644
--- a/pkgs/tools/archivers/7zz/default.nix
+++ b/pkgs/tools/archivers/7zz/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, gnugrep, p7zip }:
+{ stdenv, lib, fetchurl, p7zip }:
 
 # https://sourceforge.net/p/sevenzip/discussion/45797/thread/7fe6c21efa/
 stdenv.mkDerivation rec {
@@ -14,19 +14,22 @@ stdenv.mkDerivation rec {
 
   # we need https://github.com/nidud/asmc/tree/master/source/asmc/linux in order
   # to build with the optimized assembler but that doesn't support building with
-  # GCC
-  # "../../cmpl_gcc_x64.mak";
-  makefile = "../../cmpl_gcc.mak";
+  # GCC: https://github.com/nidud/asmc/issues/8
+  makefile = "../../cmpl_gcc.mak"; # "../../cmpl_gcc_x64.mak";
 
   NIX_CFLAGS_COMPILE = [ "-Wno-error=maybe-uninitialized" ];
 
-  nativeBuildInputs = [ gnugrep p7zip ];
+  nativeBuildInputs = [ p7zip ];
 
   enableParallelBuilding = true;
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm555 -t $out/bin b/g/7zz
     install -Dm444 -t $out/share/doc/${pname} ../../../../DOC/*.txt
+
+    runHook postInstall
   '';
 
   doInstallCheck = true;
