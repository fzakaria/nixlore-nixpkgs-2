From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] consul: fix format reference
Date: Mon, 28 Dec 2020 13:16:14 +0000
Message-ID: <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798/commits/f84c234a4f328b5c181cb9c955798cdfb5f57240
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index d1ff6b46f4b6..75be4fdf82fe 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -3,7 +3,7 @@
 with lib;
 let
   cfg = config.services.consul;
-  json = pkgs.formats.json { };
+  format = pkgs.formats.json { };
   settings = {
     data_dir = "/var/lib/consul";
   } // cfg.settings;
@@ -114,7 +114,7 @@ in
     mkMerge [
       {
         environment = {
-          etc."consul.json".source = json.generate "consul.json" settings;
+          etc."consul.json".source = format.generate "consul.json" settings;
           systemPackages = [ cfg.package ];
         };
 
