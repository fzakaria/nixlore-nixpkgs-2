From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nftables: Make ruleset.conf be rulesetFile to fix preCheckRuleset
Date: Mon, 08 May 2023 18:05:46 +0000
Message-ID: <230745.patch.fb308b90f45d@nixpkgs.nixlore.dev>
In-Reply-To: <230745@nixpkgs.nixlore.dev>
References: <230745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230745/commits/fb308b90f45debd5e087b9bb9fd90a8b8773de0b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `rulesetFile` is set, `ruleset.conf` is just a file that includes
that. This makes preCheckRuleset difficult to use since transforming
`ruleset.conf` doesn’t do much anything useful and `rulesetFile` is
probably in the store and so read-only. One could manually `cp
${cfg.rulesetFile} ruleset.conf`, but we might as well do that since, I
think, one wants that in almost all scenarios.

Since the wrapper file when specifying `rulesetFile` is an
implementation detail of this module, I don’t feel this behavior needs
documenting.
---
 nixos/modules/services/networking/nftables.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 0e4cd6fa1503..3f7e9b74da35 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -279,7 +279,7 @@ in
             ''}
           '';
           checkPhase = lib.optionalString cfg.checkRuleset ''
-            cp $out ruleset.conf
+            cp ${if lib.isStorePath cfg.rulesetFile then cfg.rulesetFile else "$out"} ruleset.conf
             sed 's|include "${deletionsScriptVar}"||' -i ruleset.conf
             ${cfg.preCheckRuleset}
             export NIX_REDIRECTS=/etc/protocols=${pkgs.buildPackages.iana-etc}/etc/protocols:/etc/services=${pkgs.buildPackages.iana-etc}/etc/services
