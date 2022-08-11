From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gvfs: enable udisks2
Date: Thu, 11 Aug 2022 00:48:33 +0000
Message-ID: <186028.patch.90d88829da22@nixpkgs.nixlore.dev>
In-Reply-To: <186028@nixpkgs.nixlore.dev>
References: <186028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186028/commits/90d88829da22d5b90048ce6c82bb164b660ddab8
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can be used by gvfs and is disabled by default after
f7637100655127dffbe14011b45be6a71f0e203d
---
 nixos/modules/services/desktops/gvfs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/gvfs.nix b/nixos/modules/services/desktops/gvfs.nix
index 4aa6412aaa5f..84cd29638723 100644
--- a/nixos/modules/services/desktops/gvfs.nix
+++ b/nixos/modules/services/desktops/gvfs.nix
@@ -56,6 +56,8 @@ in
 
     services.udev.packages = [ pkgs.libmtp.out ];
 
+    services.udisks2.enable = true;
+
     # Needed for unwrapped applications
     environment.sessionVariables.GIO_EXTRA_MODULES = [ "${cfg.package}/lib/gio/modules" ];
 
