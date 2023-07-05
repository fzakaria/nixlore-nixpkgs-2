From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nftables: use environment.etc for redirects
Date: Wed, 05 Jul 2023 12:09:18 +0000
Message-ID: <241680.patch.75e405c156ca@nixpkgs.nixlore.dev>
In-Reply-To: <241680@nixpkgs.nixlore.dev>
References: <241680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241680/commits/75e405c156caa918874ab00e8e6b73691a17d644
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nftables.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index ea5c149efd17..8d409704ad3c 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -44,13 +44,13 @@ in
     networking.nftables.checkRulesetRedirects = mkOption {
       type = types.addCheck (types.attrsOf types.path) (attrs: all types.path.check (attrNames attrs));
       default = {
-        "/etc/protocols" = "${pkgs.buildPackages.iana-etc}/etc/protocols";
-        "/etc/services" = "${pkgs.buildPackages.iana-etc}/etc/services";
+        "/etc/protocols" = config.environment.etc.protocols.source;
+        "/etc/services" = config.environment.etc.services.source;
       };
       defaultText = literalExpression ''
         {
-          "/etc/protocols" = "''${pkgs.buildPackages.iana-etc}/etc/protocols";
-          "/etc/services" = "''${pkgs.buildPackages.iana-etc}/etc/services";
+          "/etc/protocols" = config.environment.etc.protocols.source;
+          "/etc/services" = config.environment.etc.services.source;
         }
       '';
       description = mdDoc ''
