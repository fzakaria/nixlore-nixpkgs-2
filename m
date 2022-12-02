From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] add overrideLocalDns
Date: Fri, 02 Dec 2022 22:42:16 +0000
Message-ID: <204191.patch.a843a3af0c37@nixpkgs.nixlore.dev>
In-Reply-To: <204191@nixpkgs.nixlore.dev>
References: <204191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204191/commits/a843a3af0c371240711a0b473e56dda2c5443e96
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index b5cc469e48df..9f07bf38a834 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -215,6 +215,15 @@ in
           '';
         };
 
+        overrideLocalDns = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            Whether to use [Override local DNS](https://tailscale.com/kb/1054/dns/).
+          '';
+          example = true;
+        };
+
         domains = mkOption {
           type = types.listOf types.str;
           default = [ ];
@@ -385,6 +394,7 @@ in
       
       dns_config = {
         nameservers = mkDefault cfg.dns.nameservers;
+        override_local_dns = mkDefault cfg.dns.overrideLocalDns;
         domains = mkDefault cfg.dns.domains;
         magic_dns = mkDefault cfg.dns.magicDns;
         base_domain = mkDefault cfg.dns.baseDomain;
