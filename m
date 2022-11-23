From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] bootspec: use source
Date: Wed, 23 Nov 2022 10:58:34 +0000
Message-ID: <202497.patch.308e09c57da1@nixpkgs.nixlore.dev>
In-Reply-To: <202497@nixpkgs.nixlore.dev>
References: <202497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202497/commits/308e09c57da1df2abeccc236431a2675a2b38555
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/bootspec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index 966d532f4208..2bd5ee3d32d3 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -24,7 +24,7 @@ let
                 esp = config.boot.loader.efi.efiSysMountPoint;
                 systemd = config.systemd.package;
                 bootctl = "${config.systemd.package}/bin/bootctl";
-                osRelease = config.environment.etc."os-release".path;
+                osRelease = config.environment.etc."os-release".source;
               } else {};
             });
 
