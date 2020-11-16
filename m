From: "Carla Cao" <ccao001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos darkhttpd: add chroot option to darkhttpd service
Date: Mon, 16 Nov 2020 20:23:08 +0000
Message-ID: <103991.patch.ef7672e62480@nixpkgs.nixlore.dev>
In-Reply-To: <103991@nixpkgs.nixlore.dev>
References: <103991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103991/commits/ef7672e624801745fc9da9a0ea82d5d65fcf60ea
X-GitHub-Login: 80aff123-9163-4f3e-a93d-4a2f35af9be1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the option to enable the chroot in the darkhttpd service.
---
 nixos/modules/services/web-servers/darkhttpd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
index d6649fd472d9..c1cde19ca308 100644
--- a/nixos/modules/services/web-servers/darkhttpd.nix
+++ b/nixos/modules/services/web-servers/darkhttpd.nix
@@ -10,6 +10,7 @@ let
     "--port ${toString cfg.port}"
     "--addr ${cfg.address}"
   ] ++ cfg.extraArgs
+    ++ optional cfg.chrootServer             "--chroot"
     ++ optional cfg.hideServerId             "--no-server-id"
     ++ optional config.networking.enableIPv6 "--ipv6");
 
@@ -50,6 +51,14 @@ in {
       '';
     };
 
+    chrootServer = mkOption {
+      type = bool;
+      default = false;
+      description = ''
+        Lock server into its root directory for added security.
+      '';
+    };
+
     extraArgs = mkOption {
       type = listOf str;
       default = [];
