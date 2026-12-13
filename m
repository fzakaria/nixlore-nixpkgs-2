From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openjade: added dsssl installation
Date: Sun, 13 Dec 2026 11:35:12 +0000
Message-ID: <601807.patch.58c4d083809d@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/58c4d083809dcd967ff765c4766e47e818352675
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113512.RC2FHYdfKoLxJMiRRWZNZvSUCPNoZSsMQmzpTxwaytI@z>

---
 pkgs/by-name/op/openjade/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/op/openjade/package.nix b/pkgs/by-name/op/openjade/package.nix
index c8e41ecf1bf6..0e6496255ea3 100644
--- a/pkgs/by-name/op/openjade/package.nix
+++ b/pkgs/by-name/op/openjade/package.nix
@@ -17,19 +17,35 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./msggen.patch ];
 
+  # Fix "Collector::~Collector(): Assertion `p->hasFinalizer_' failed" abort
+  # when processing DocBook DSSSL stylesheets with modern compilers.
+  env.NIX_CFLAGS_COMPILE = "-O0";
+
   buildInputs = [
     opensp
     perl
   ];
 
+  __structuredAttrs = true;
+
+  strictDepes = true;
+
   configureFlags = [
     "--enable-spincludedir=${opensp}/include/OpenSP"
     "--enable-splibdir=${opensp}/lib"
   ];
 
+  # Install DSSSL catalog/DTDs so openjade can resolve DSSSL stylesheet declarations
+  # (e.g. -//James Clark//DTD DSSSL Style Sheet//EN).
+  postInstall = ''
+    install -Dm644 -t $out/share/sgml/openjade \
+      dsssl/catalog dsssl/*.dtd dsssl/*.dsl
+  '';
+
   meta = {
     description = "Implementation of DSSSL, an ISO standard for formatting SGML (and XML) documents";
     mainProgram = "openjade";
+    maintainers = with lib.maintainers; [ guelakais ];
     license = lib.licenses.mit;
     homepage = "https://openjade.sourceforge.net/";
     platforms = lib.platforms.linux;
