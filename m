From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnsmasq: allow custom package
Date: Thu, 05 Oct 2023 17:48:44 +0000
Message-ID: <259228.patch.7094f1ec0ee8@nixpkgs.nixlore.dev>
In-Reply-To: <259228@nixpkgs.nixlore.dev>
References: <259228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259228/commits/7094f1ec0ee881898c8c06df044cf3611157e944
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow a custom package to be used for dnsmasq service.
---
 nixos/modules/services/networking/dnsmasq.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 4886654e8c03..14bbe334e50d 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.dnsmasq;
-  dnsmasq = pkgs.dnsmasq;
+  dnsmasq = cfg.package;
   stateDir = "/var/lib/dnsmasq";
 
   # True values are just put as `name` instead of `name=true`, and false values
@@ -53,6 +53,8 @@ in
         '';
       };
 
+      package = mkPackageOptionMD pkgs "dnsmasq" {};
+
       resolveLocalQueries = mkOption {
         type = types.bool;
         default = true;
