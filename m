From: "Alex Vanderpot" <alex@vanderpot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] install libqmi if fcc unlock is enabled
Date: Sat, 11 Feb 2023 06:03:04 +0000
Message-ID: <215773.patch.0651fede118c@nixpkgs.nixlore.dev>
In-Reply-To: <215773@nixpkgs.nixlore.dev>
References: <215773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215773/commits/0651fede118cd0103a779b76872cb54827abf78b
X-GitHub-Login: ajvpot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 3b28cec83cb7..39a96e4b0791 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -480,6 +480,7 @@ in {
     };
 
     systemd.services.ModemManager.aliases = [ "dbus-org.freedesktop.ModemManager1.service" ];
+    systemd.services.ModemManager.path = [ pkgs.libqmi ] // optionalAttrs cfg.enableFccUnlock;
 
     systemd.services.NetworkManager-dispatcher = {
       wantedBy = [ "network.target" ];
