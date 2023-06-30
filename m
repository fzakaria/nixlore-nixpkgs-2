From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tpm2: use session variables for tpm config
Date: Fri, 30 Jun 2023 21:43:42 +0000
Message-ID: <240800.patch.6b23b47ea239@nixpkgs.nixlore.dev>
In-Reply-To: <240800@nixpkgs.nixlore.dev>
References: <240800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240800/commits/6b23b47ea2393600c8819d99eee27df803d83b43
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the TPM to be used by processes running under sudo, for
example.
---
 nixos/modules/security/tpm2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index 888ad3618e17..1b1d3c44129f 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -140,7 +140,7 @@ in {
       };
       users.groups.${cfg.tssGroup} = lib.mkIf (cfg.tssGroup == "tss") {};
 
-      environment.variables = let
+      environment.sessionVariables = let
         tctiOption = if cfg.tctiEnvironment.interface == "tabrmd" then
             cfg.tctiEnvironment.tabrmdConf
           else
