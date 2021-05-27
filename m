From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: fix build on aarch64-darwin
Date: Thu, 27 May 2021 05:37:32 +0000
Message-ID: <124571.patch.b97bc8f329f9@nixpkgs.nixlore.dev>
In-Reply-To: <124571@nixpkgs.nixlore.dev>
References: <124571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124571/commits/b97bc8f329f9de00e63a2b27da6696435de4915a
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/generic.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index ad044d3968e8..79ee61eddf26 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -47,7 +47,11 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
   NATIVE_FULL_AOT = "1";
   LIBRARY_PATH = "${lib.getLib stdenv.cc.libc}/lib";
 } // lib.optionalAttrs stdenv.isDarwin {
-  CFLAGS = "-DMAC_OS_X_VERSION_MAX_ALLOWED=101200";
+  CFLAGS =
+    let
+      version = lib.versions.splitVersion stdenv.hostPlatform.darwinMinVersion;
+      part = i: lib.fixedWidthNumber 2 (if i < builtins.length version then lib.elemAt version i else 0);
+    in "-DMAC_OS_X_VERSION_MAX_ALLOWED=${part 0}${part 1}${part 2}";
 } // {
   inherit pname version patches;
 
@@ -140,6 +144,12 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
     ++ lib.optional withImageMagick "--with-imagemagick"
     ;
 
+  # Emacs checks for arm-apple-darwin, but our configuration is
+  # aarch64-apple-darwin. Force enable DO_CODESIGN.
+  preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+    sed -i 's/^DO_CODESIGN=.*/DO_CODESIGN=yes/' src/Makefile.in
+  '';
+
   installTargets = [ "tags" "install" ];
 
   postInstall = ''
