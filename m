From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] nixos/services/networking/nftables: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:19 +0000
Message-ID: <243023.patch.04f541318419@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/04f54131841997babc136cf1aa1fa1f8e266a441
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nftables.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index ada9b83716a5..57a46afd8aed 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -312,7 +312,7 @@ in
                 ''
               else ""}
           '';
-          checkPhase = lib.optionalString cfg.checkRuleset ''
+          installCheckPhase = lib.optionalString cfg.checkRuleset ''
             cp $out ruleset.conf
             sed 's|include "${deletionsScriptVar}"||' -i ruleset.conf
             ${cfg.preCheckRuleset}
