From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/swap: make sure all kernel modules are loaded before creating swap devices.
Date: Thu, 22 Jun 2023 10:11:42 +0000
Message-ID: <239163.patch.c8109aa5d337@nixpkgs.nixlore.dev>
In-Reply-To: <239163@nixpkgs.nixlore.dev>
References: <239163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239163/commits/c8109aa5d337ae4d9cb40618989ae59f7a6cacdf
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mkswap service fails for file-backed swap devices if the loop module has not been loaded before the service runs.
---
 nixos/modules/config/swap.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index 0a7e45bffb26..ea33aefe05d2 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -252,6 +252,8 @@ in
           let realDevice' = escapeSystemdPath sw.realDevice;
           in nameValuePair "mkswap-${sw.deviceName}"
           { description = "Initialisation of swap device ${sw.device}";
+            requires = [ "systemd-modules-load.service" ];
+            after = [ "systemd-modules-load.service" ];
             wantedBy = [ "${realDevice'}.swap" ];
             before = [ "${realDevice'}.swap" ];
             path = [ pkgs.util-linux pkgs.e2fsprogs ]
