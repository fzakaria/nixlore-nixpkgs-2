From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] poke: only wrap poke-gui with TCLLIBPATH
Date: Sat, 30 Jul 2022 03:08:02 +0000
Message-ID: <183876.patch.31d811d1b595@nixpkgs.nixlore.dev>
In-Reply-To: <183876@nixpkgs.nixlore.dev>
References: <183876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183876/commits/31d811d1b595b105757f99001d67e480d2bf64f1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8438227293eb0f2c0f1bf8ea48198620dc3a0d5)
---
 pkgs/applications/editors/poke/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
index d8f2dcf1ffcd..1bfd690dd24f 100644
--- a/pkgs/applications/editors/poke/default.nix
+++ b/pkgs/applications/editors/poke/default.nix
@@ -5,10 +5,9 @@
 , help2man
 , pkg-config
 , texinfo
-, makeWrapper
 , boehmgc
 , readline
-, guiSupport ? false, tcl, tcllib, tk
+, guiSupport ? false, makeWrapper, tcl, tcllib, tk
 , miSupport ? true, json_c
 , nbdSupport ? !stdenv.isDarwin, libnbd
 , textStylingSupport ? true
@@ -75,6 +74,15 @@ in stdenv.mkDerivation rec {
     moveToOutput share/vim "$out"
   '';
 
+  postFixup = lib.optionalString guiSupport ''
+    wrapProgram "$out/bin/poke-gui" \
+      --prefix TCLLIBPATH ' ' "$TCLLIBPATH"
+
+    # Prevent tclPackageHook from auto-wrapping all binaries, we only
+    # need to wrap poke-gui
+    unset TCLLIBPATH
+  '';
+
   passthru = {
     updateScript = writeScript "update-poke" ''
       #!/usr/bin/env nix-shell
