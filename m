From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openjade: added dsssl installation
Date: Sun, 13 Dec 2026 11:35:12 +0000
Message-ID: <601807.patch.bc6dfce7b4aa@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/bc6dfce7b4aa0548e190817bc2c6750f473a68da
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjade/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/op/openjade/package.nix b/pkgs/by-name/op/openjade/package.nix
index c8e41ecf1bf6..b9e8672671eb 100644
--- a/pkgs/by-name/op/openjade/package.nix
+++ b/pkgs/by-name/op/openjade/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./msggen.patch ];
 
+  # Fix "Collector::~Collector(): Assertion `p->hasFinalizer_' failed" abort
+  # when processing DocBook DSSSL stylesheets with modern compilers.
+  env.NIX_CFLAGS_COMPILE = "-O0";
+
   buildInputs = [
     opensp
     perl
@@ -27,6 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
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
