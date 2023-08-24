From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dae: add confgFile option
Date: Thu, 24 Aug 2023 13:00:01 +0000
Message-ID: <251161.patch.3469c234d561@nixpkgs.nixlore.dev>
In-Reply-To: <251161@nixpkgs.nixlore.dev>
References: <251161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251161/commits/3469c234d561bf4ba6134fdb907362aca127d29e
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dae.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index 231c555b33030..84189b71e34b0 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -9,12 +9,24 @@ in
     services.dae = {
       enable = lib.options.mkEnableOption (lib.mdDoc "the dae service");
       package = lib.mkPackageOptionMD pkgs "dae" { };
+      configFile = lib.mkOption {
+        type = lib.types.path;
+        default = "/etc/dae/config.dae";
+        example = "/path/to/your/config.dae";
+        description = lib.mdDoc ''
+          The path of dae config file, end with `.dae`.
+        '';
+      };
     };
   };
 
   config = lib.mkIf config.services.dae.enable {
     networking.firewall.allowedTCPPorts = [ 12345 ];
     networking.firewall.allowedUDPPorts = [ 12345 ];
+    environment.etc."dae/config.dae" = {
+      mode = "0400";
+      source = cfg.configFile;
+    };
 
     systemd.services.dae = {
       unitConfig = {
