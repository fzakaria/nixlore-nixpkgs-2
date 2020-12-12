From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: allow disabling common-config
Date: Sat, 12 Dec 2020 16:26:53 +0000
Message-ID: <106756.patch.4abb047ef4c4@nixpkgs.nixlore.dev>
In-Reply-To: <106756@nixpkgs.nixlore.dev>
References: <106756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106756/commits/4abb047ef4c4cf66d7d4cad160d0c903a190079f
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for building kernels for embedded systems with the
nixpkgs kernel config tools.
---
 pkgs/os-specific/linux/kernel/generic.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index dd3050a93eef..7aa13550b0a9 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -23,6 +23,9 @@
 , # kernel intermediate config overrides, as a set
  structuredExtraConfig ? {}
 
+, # use default config for nixos kernels (disable for embedded use)
+  useCommonConfig ? true
+
 , # The version number used for the module directory
   modDirVersion ? version
 
@@ -159,13 +162,11 @@ let
       #   check = false;
       # The result is a set of two attributes
       moduleStructuredConfig = (lib.evalModules {
-        modules = [
-          module
-          { settings = commonStructuredConfig; _file = "pkgs/os-specific/linux/kernel/common-config.nix"; }
-          { settings = structuredExtraConfig; _file = "structuredExtraConfig"; }
-        ]
-        ++  structuredConfigFromPatches
-        ;
+        modules =
+          [module]
+          ++ lib.optional useCommonConfig { settings = commonStructuredConfig; _file = "pkgs/os-specific/linux/kernel/common-config.nix"; }
+          ++ [{ settings = structuredExtraConfig; _file = "structuredExtraConfig"; }]
+          ++  structuredConfigFromPatches;
       }).config;
 
       structuredConfig = moduleStructuredConfig.settings;
