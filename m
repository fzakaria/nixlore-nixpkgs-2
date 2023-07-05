From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nftables: add redirect for /etc/hosts
Date: Wed, 05 Jul 2023 12:09:19 +0000
Message-ID: <241680.patch.0ab3a1fd7888@nixpkgs.nixlore.dev>
In-Reply-To: <241680@nixpkgs.nixlore.dev>
References: <241680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241680/commits/0ab3a1fd7888ce09e480787a0c6cd11bbfc97a7e
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nftables.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 8d409704ad3c..4d43dbc99db7 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -44,11 +44,13 @@ in
     networking.nftables.checkRulesetRedirects = mkOption {
       type = types.addCheck (types.attrsOf types.path) (attrs: all types.path.check (attrNames attrs));
       default = {
+        "/etc/hosts" = config.environment.etc.hosts.source;
         "/etc/protocols" = config.environment.etc.protocols.source;
         "/etc/services" = config.environment.etc.services.source;
       };
       defaultText = literalExpression ''
         {
+          "/etc/hosts" = config.environment.etc.hosts.source;
           "/etc/protocols" = config.environment.etc.protocols.source;
           "/etc/services" = config.environment.etc.services.source;
         }
