From: =?utf-8?q?Fabian_K=C3=B6hler?= <fabian.koehler@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: Add restricted_nameservers option to configure SplitDNS.
Date: Wed, 06 Apr 2022 10:28:16 +0000
Message-ID: <167513.patch.83dbc8aa6610@nixpkgs.nixlore.dev>
In-Reply-To: <167513@nixpkgs.nixlore.dev>
References: <167513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167513/commits/83dbc8aa6610cd1b8c73d997caca97bccb195ae7
X-GitHub-Login: f-koehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ckie <25263210+ckiee@users.noreply.github.com>
---
 .../modules/services/networking/headscale.nix  | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 091d2a938cd4..96ade01cc7b6 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -204,6 +204,23 @@ in
           '';
         };
 
+        restrictedNameservers = mkOption {
+          type = with types; attrsOf (listOf str);
+          default = {};
+          description = ''
+            A list of search domains and the DNS to query for each one.
+            See <link xlink:href="https://tailscale.com/kb/1054/dns">Split DNS</link>.
+          '';
+          example = lib.literalExpression ''
+            {
+              "foo.bar.com" = [
+                "1.1.1.1"
+                "8.8.8.8"
+              ];
+            }
+            '';
+        };
+
         domains = mkOption {
           type = types.listOf types.str;
           default = [ ];
@@ -371,6 +388,7 @@ in
 
       dns_config = {
         nameservers = mkDefault cfg.dns.nameservers;
+        restricted_nameservers = mkDefault cfg.dns.restrictedNameservers;
         domains = mkDefault cfg.dns.domains;
         magic_dns = mkDefault cfg.dns.magicDns;
         base_domain = mkDefault cfg.dns.baseDomain;
