From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] bootspec: add systemd
Date: Wed, 23 Nov 2022 10:58:33 +0000
Message-ID: <202497.patch.916c57ff97da@nixpkgs.nixlore.dev>
In-Reply-To: <202497@nixpkgs.nixlore.dev>
References: <202497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202497/commits/916c57ff97daced46cabe466dd80c44a7234ee0b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/bootspec.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index 27aa3ddd6ec3..966d532f4208 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -22,6 +22,7 @@ let
 
               extension = if config.boot.loader.efi.enable then {
                 esp = config.boot.loader.efi.efiSysMountPoint;
+                systemd = config.systemd.package;
                 bootctl = "${config.systemd.package}/bin/bootctl";
                 osRelease = config.environment.etc."os-release".path;
               } else {};
