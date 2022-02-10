From: "linj" <linj.dev@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/undervolt: respect services.undervolt.package
Date: Thu, 10 Feb 2022 20:04:41 +0000
Message-ID: <159025.patch.c9013da69556@nixpkgs.nixlore.dev>
In-Reply-To: <159025@nixpkgs.nixlore.dev>
References: <159025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159025/commits/c9013da695562b5cef6be32ab3dbe6e4fc0ad348
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch also removes useless systemd.services.undervolt.path.

Fixes #156668
---
 nixos/modules/services/hardware/undervolt.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
index 212c0227c0d0..a743bbf21c8c 100644
--- a/nixos/modules/services/hardware/undervolt.nix
+++ b/nixos/modules/services/hardware/undervolt.nix
@@ -164,8 +164,6 @@ in
     environment.systemPackages = [ cfg.package ];
 
     systemd.services.undervolt = {
-      path = [ pkgs.undervolt ];
-
       description = "Intel Undervolting Service";
 
       # Apply undervolt on boot, nixos generation switch and resume
@@ -175,7 +173,7 @@ in
       serviceConfig = {
         Type = "oneshot";
         Restart = "no";
-        ExecStart = "${pkgs.undervolt}/bin/undervolt ${toString cliArgs}";
+        ExecStart = "${cfg.package}/bin/undervolt ${toString cliArgs}";
       };
     };
 
