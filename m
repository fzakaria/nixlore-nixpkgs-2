From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openjade: added dsssl installation
Date: Sun, 13 Dec 2026 11:35:14 +0000
Message-ID: <601807.patch.867e360595f3@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/867e360595f30585054bd55e2284c17c6dee72a1
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/op-geth/package.nix  |  4 ++++
 pkgs/by-name/op/openjade/package.nix | 11 +++++++++++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/by-name/op/op-geth/package.nix b/pkgs/by-name/op/op-geth/package.nix
index 8c6d98e5e21b..ed96dce66fd0 100644
--- a/pkgs/by-name/op/op-geth/package.nix
+++ b/pkgs/by-name/op/op-geth/package.nix
@@ -38,6 +38,10 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
   meta = {
     # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
     broken = true;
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
