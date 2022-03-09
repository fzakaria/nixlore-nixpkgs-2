From: "Giulio De Pasquale" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Jellyfin: Fix NVENC, NVDEC usage by allowing AF_UNIX
Date: Wed, 09 Mar 2022 19:45:03 +0000
Message-ID: <163491.patch.3b944f4c0cc6@nixpkgs.nixlore.dev>
In-Reply-To: <163491@nixpkgs.nixlore.dev>
References: <163491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163491/commits/3b944f4c0cc6bfe1777909aa692028a9df8311ed
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix NVENC, NVDEC usage when transcoding with hardware capabilities
---
 nixos/modules/services/misc/jellyfin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index b9d54f27edc2..cc8d6f027b6c 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -84,7 +84,7 @@ in
 
         RestrictNamespaces = true;
         # AF_NETLINK needed because Jellyfin monitors the network connection
-        RestrictAddressFamilies = [ "AF_NETLINK" "AF_INET" "AF_INET6" ];
+        RestrictAddressFamilies = [ "AF_NETLINK" "AF_INET" "AF_INET6" "AF_UNIX" ];
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
 
