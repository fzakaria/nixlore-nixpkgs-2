From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission: add libstdc++ and libgcc_s permissions to apparmor profile
Date: Fri, 05 Jun 2020 09:50:47 +0000
Message-ID: <89530.patch.da7c9a6c40bf@nixpkgs.nixlore.dev>
In-Reply-To: <89530@nixpkgs.nixlore.dev>
References: <89530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89530/commits/da7c9a6c40bfe830e6b0e0d5f412a05d07c8d4e6
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/transmission.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index e7f5aaed844e..1bfcf2de82f8 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -179,6 +179,8 @@ in
           ${getLib pkgs.utillinuxMinimal.out}/lib/libblkid.so.* mr,
           ${getLib pkgs.utillinuxMinimal.out}/lib/libmount.so.* mr,
           ${getLib pkgs.utillinuxMinimal.out}/lib/libuuid.so.* mr,
+          ${getLib pkgs.gcc.cc.lib}/lib/libstdc++.so.* mr,
+          ${getLib pkgs.gcc.cc.lib}/lib/libgcc_s.so.* mr,
 
           @{PROC}/sys/kernel/random/uuid   r,
           @{PROC}/sys/vm/overcommit_memory r,
