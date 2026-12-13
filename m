From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openjade: added dsssl installation
Date: Sun, 13 Dec 2026 11:35:13 +0000
Message-ID: <601807.patch.760e4b2137e4@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/760e4b2137e4d36e4efd2483cc37f59e6fb49f63
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/op-geth/package.nix  |  4 ++++
 pkgs/by-name/op/openjade/package.nix | 12 ++++++++++++
 2 files changed, 16 insertions(+)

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
index c8e41ecf1bf6..5eea289632e8 100644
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
@@ -27,9 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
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
