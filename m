From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/79] Revert "nixos/activation-scripts: turn off `var`-script for containers"
Date: Tue, 05 Oct 2021 19:46:52 +0000
Message-ID: <140669.patch.0caa2608cfdd@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/0caa2608cfddb144a1cbb7e62c84d1a3fe005ddf
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6f281b9ad31cf6d9ef396de788d06ea4e35f8112.

This is actually not a good idea since the `var`-activation-script is
actually the component that ensures that `/var/empty` exists which is
`$HOME` for quite a number of services.
---
 nixos/modules/system/activation/activation-script.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index bb0cb1d6b3b0..d6f14d01dbaa 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -212,7 +212,7 @@ in
 
     system.activationScripts.stdio = ""; # obsolete
 
-    system.activationScripts.var = mkIf (!config.boot.isContainer)
+    system.activationScripts.var =
       ''
         # Various log/runtime directories.
 
