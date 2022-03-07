From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] haskellPackages.Spock-core: patch for GHC 9.0 support
Date: Mon, 07 Mar 2022 20:15:54 +0000
Message-ID: <163203.patch.e117482cd4e4@nixpkgs.nixlore.dev>
In-Reply-To: <163203@nixpkgs.nixlore.dev>
References: <163203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163203/commits/e117482cd4e4a282c57474953e83dec2aa3619e2
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1f5aae0ce99f..a960627f5239 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1355,7 +1355,15 @@ self: super: {
   stm-containers = dontCheck super.stm-containers;
 
   # Fails with "supports custom headers"
-  Spock-core = dontCheck super.Spock-core;
+  # Patch for GHC 9.0 support
+  Spock-core = dontCheck (appendPatches [
+    (pkgs.fetchpatch {
+      name = "Spock-core-GHC-9.0.patch";
+      url = "https://github.com/agrafix/Spock/commit/25c75961c4aaaa2e81c9e2afd3d758f2b643f9df.patch";
+      sha256 = "03854yvda7dclz60fb1b5q8qx6zq2yjbvlyj994352xsz0lz2qan";
+      stripLen = 1;
+    })
+  ] super.Spock-core);
 
   # hasura packages need some extra care
   graphql-engine = overrideCabal (drv: {
