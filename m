From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] consul: fix settings generate call
Date: Mon, 28 Dec 2020 13:16:13 +0000
Message-ID: <107798.patch.f587132be56c@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798/commits/f587132be56ca94af2d23ed83956e3910da962ea
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index c089ec1bcdcf..d1ff6b46f4b6 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -3,6 +3,7 @@
 with lib;
 let
   cfg = config.services.consul;
+  json = pkgs.formats.json { };
   settings = {
     data_dir = "/var/lib/consul";
   } // cfg.settings;
@@ -113,7 +114,7 @@ in
     mkMerge [
       {
         environment = {
-          etc."consul.json".source = json.generate settings;
+          etc."consul.json".source = json.generate "consul.json" settings;
           systemPackages = [ cfg.package ];
         };
 
