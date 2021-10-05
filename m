From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/79] nixos/activation-scripts: turn off `var`-script for containers
Date: Tue, 05 Oct 2021 19:46:51 +0000
Message-ID: <140669.patch.85b8882bed92@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/85b8882bed9278d1d3e02aedcc833409945ea740
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already taken care of and only causes `permission denied`-errors
that make config activations seem failed even though they aren't.
---
 nixos/modules/system/activation/activation-script.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index d6f14d01dbaa..bb0cb1d6b3b0 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -212,7 +212,7 @@ in
 
     system.activationScripts.stdio = ""; # obsolete
 
-    system.activationScripts.var =
+    system.activationScripts.var = mkIf (!config.boot.isContainer)
       ''
         # Various log/runtime directories.
 
