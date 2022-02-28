From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/modules/services/networking/wg-quick.nix
Date: Mon, 28 Feb 2022 13:25:10 +0000
Message-ID: <162219.patch.5c64acad5443@nixpkgs.nixlore.dev>
In-Reply-To: <162219@nixpkgs.nixlore.dev>
References: <162219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162219/commits/5c64acad5443cd4d33ab72ab4808807b1bb20e3f
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 nixos/modules/services/networking/wg-quick.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
index f53f368d1bfd..45fe25c67266 100644
--- a/nixos/modules/services/networking/wg-quick.nix
+++ b/nixos/modules/services/networking/wg-quick.nix
@@ -254,7 +254,7 @@ let
         description = "wg-quick WireGuard Tunnel - ${name}";
         requires = [ "network-online.target" ];
         after = [ "network.target" "network-online.target" ];
-        wantedBy = if values.autostart then [ "multi-user.target" ] else [];
+        wantedBy = optional values.autostart "multi-user.target";
         environment.DEVICE = name;
         path = [ pkgs.kmod pkgs.wireguard-tools ];
 
