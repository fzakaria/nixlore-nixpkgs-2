From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs: fix virt-* wrappers
Date: Tue, 09 Aug 2022 07:08:24 +0000
Message-ID: <185752.patch.316630c02655@nixpkgs.nixlore.dev>
In-Reply-To: <185752@nixpkgs.nixlore.dev>
References: <185752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185752/commits/316630c026557312885d220540efa954b7a22cfb
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The virt-* scripts provided by upstream rely on a correct $0, so they
cannot be wrapped themselves. The scripts call the guestfish binary,
which is wrapped itself.

Fix this by not wrapping the scripts, but use substituteInPlace to call
the binary guestfish wrapper, which can be execed with an overridden $0
and will set all the required environment variables.
---
 pkgs/development/libraries/libguestfs/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index e2da1a30ff14..bfa5c34fcbd0 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , pkg-config
 , autoreconfHook
-, makeWrapper
+, makeBinaryWrapper
 , ncurses
 , cpio
 , gperf
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     flex
     getopt
     gperf
-    makeWrapper
+    makeBinaryWrapper
     pkg-config
     qemu
   ] ++ (with perlPackages; [ perl libintl-perl GetoptLong ModuleBuild ])
@@ -120,9 +120,14 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mv "$out/lib/ocaml/guestfs" "$OCAMLFIND_DESTDIR/guestfs"
     for bin in $out/bin/*; do
-      wrapProgram "$bin" \
-        --prefix PATH     : "$out/bin:${hivex}/bin:${qemu}/bin" \
-        --prefix PERL5LIB : "$out/${perlPackages.perl.libPrefix}"
+      if isScript "$bin"; then
+        substituteInPlace "$bin" \
+          --replace guestfish "$out/bin/guestfish"
+      elif isELF "$bin"; then
+        wrapProgram "$bin" \
+          --prefix PATH     : "$out/bin:${hivex}/bin:${qemu}/bin" \
+          --prefix PERL5LIB : "$out/${perlPackages.perl.libPrefix}"
+      fi
     done
   '';
 
