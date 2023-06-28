From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] haskellPackages.pandoc-cli: get building
Date: Wed, 28 Jun 2023 17:48:56 +0000
Message-ID: <240387.patch.e003a7adc1f5@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387/commits/e003a7adc1f5caeee6c197098b23ce870d81437e
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 32 +++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 99012cd2dbea..1378736d6761 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -327,8 +327,6 @@ self: super: {
   # https://github.com/techtangents/ablist/issues/1
   ABList = dontCheck super.ABList;
 
-  pandoc-cli = throwIfNot (versionOlder super.pandoc.version "3.0.0") "pandoc-cli contains the pandoc executable starting with 3.0, this needs to be considered now." (markBroken (dontDistribute super.pandoc-cli));
-
   inline-c-cpp = overrideCabal (drv: {
     patches = drv.patches or [] ++ [
       (fetchpatch {
@@ -1788,6 +1786,36 @@ self: super: {
   # https://github.com/jgm/pandoc/issues/7163
   pandoc = dontCheck super.pandoc;
 
+  # This is sort of an unfortunate situation.
+  #
+  # Since pandoc-3, the actual `pandoc` executable is in the pandoc-cli
+  # package.  It is no longer distributed in the pandoc package itself.  So for
+  # people that want to use the `pandoc` cli tool, they must use pandoc-cli.
+  #
+  # The unfortunate thing is that LTS-21 includes pandoc-3.0, but there is no
+  # release of pandoc-cli that supports pandoc-3.0.  The earliest release
+  # of pandoc-cli effectively requires pandoc-3.1.  We need a bunch of
+  # overrides to be able to build pandoc-cli with pandoc-3.0.
+  pandoc-cli = super.pandoc-cli.overrideScope (self: super: {
+    # pandoc-cli requires pandoc >= 3.1
+    pandoc = self.pandoc_3_1_4;
+
+    # pandoc depends on crypton-connection, which requires tls >= 1.7
+    tls = self.tls_1_7_0;
+
+    # pandoc depends on http-client-tls, which only starts depending
+    # on crypton-connection in http-client-tls-0.3.6.2.
+    http-client-tls = self.http-client-tls_0_3_6_2;
+
+    # pandoc requires recent versions of skylighting
+    skylighting = self.skylighting_0_13_3;
+    skylighting-core = self.skylighting-core_0_13_3;
+
+    # broken in haskellPackages
+    pandoc-lua-engine = markUnbroken super.pandoc-lua-engine;
+    pandoc-server = markUnbroken super.pandoc-server;
+  });
+
   crypton-x509 =
     lib.pipe
       super.crypton-x509
