From: "Guido Witmond" <guido@witmond.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Set the resolver to use the user specified name servers.
Date: Thu, 13 May 2021 15:09:45 +0000
Message-ID: <122843.patch.002006f24d63@nixpkgs.nixlore.dev>
In-Reply-To: <122843@nixpkgs.nixlore.dev>
References: <122843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122843/commits/002006f24d63f3d9be2d381a77704a4592cf5a4e
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug: when the user specifies `networking.nameserver` and enables
services `bind` `unbound` or `dnsmasq`, the resolver would assume
these are client resolvers and set resolvconf to 127.0.0.1. This
ignores the user specified name servers and violates the principle
of least surprise.

This change tests for explicit specified name servers before applying
the default.
---
 nixos/modules/config/resolvconf.nix        | 2 +-
 nixos/modules/services/networking/bind.nix | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
index cd0ed491383c..a45849d28b1b 100644
--- a/nixos/modules/config/resolvconf.nix
+++ b/nixos/modules/config/resolvconf.nix
@@ -25,7 +25,7 @@ let
     '' + optionalString (length resolvconfOptions > 0) ''
       # Options as described in resolv.conf(5)
       resolv_conf_options='${concatStringsSep " " resolvconfOptions}'
-    '' + optionalString cfg.useLocalResolver ''
+    '' + optionalString (config.networking.nameservers == [] && cfg.useLocalResolver) ''
       # This hosts runs a full-blown DNS resolver.
       name_servers='127.0.0.1'
     '' + cfg.extraConfig;
diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 5490c4c2c057..c0954e5dc252 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -209,8 +209,7 @@ in
 
   config = mkIf cfg.enable {
 
-    # Set resolver to default to local when the user does not specify nameservers.
-    networking.resolvconf.useLocalResolver = mkDefault config.networking.nameservers == [];
+    networking.resolvconf.useLocalResolver = true;
 
     users.users.${bindUser} =
       {
