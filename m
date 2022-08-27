From: "chengjunxie" <bbboson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: fix listenOptions
Date: Sat, 27 Aug 2022 12:37:08 +0000
Message-ID: <188498.patch.fb844b6ef694@nixpkgs.nixlore.dev>
In-Reply-To: <188498@nixpkgs.nixlore.dev>
References: <188498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188498/commits/fb844b6ef6944cfb9bfb75143176430f012bb000
X-GitHub-Login: madper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 66c94f30088f..a1c7f89a68b1 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -32,7 +32,7 @@ in
     listenOptions =
       mkOption {
         type = types.listOf types.str;
-        default = ["/run/docker.sock"];
+        default = ["fd://"];
         description =
           lib.mdDoc ''
             A list of unix and tcp docker should listen to. The format follows
@@ -230,7 +230,7 @@ in
 
       virtualisation.docker.daemon.settings = {
         group = "docker";
-        hosts = [ "fd://" ];
+        hosts = mkDefault cfg.listenOptions;
         log-driver = mkDefault cfg.logDriver;
         storage-driver = mkIf (cfg.storageDriver != null) (mkDefault cfg.storageDriver);
         live-restore = mkDefault cfg.liveRestore;
