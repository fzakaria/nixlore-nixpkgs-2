From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update nixos/modules/config/networking.nix
Date: Fri, 01 Oct 2021 14:04:40 +0000
Message-ID: <140153.patch.733cf9796ee8@nixpkgs.nixlore.dev>
In-Reply-To: <140153@nixpkgs.nixlore.dev>
References: <140153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153/commits/733cf9796ee867e13513d2846d0a1812da4ecc17
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Graham Christensen <graham@grahamc.com>
---
 nixos/modules/config/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 5ad4c1ca3f9f..447b25476bc2 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -175,7 +175,7 @@ in
       hostnames = # Note: The FQDN (canonical hostname) has to come first:
         optional (cfg.hostName != "" && cfg.domain != null) "${cfg.hostName}.${cfg.domain}"
         ++ optional (cfg.hostName != "") cfg.hostName; # Then the hostname (without the domain)
-    in optionalAttrs cfg.addFQDNAndHostnameEntries ({
+    in optionalAttrs cfg.includeFQDNAndHostnameEntries ({
       "127.0.0.2" = hostnames;
     } // optionalAttrs cfg.enableIPv6 {
       "::1" = hostnames;
