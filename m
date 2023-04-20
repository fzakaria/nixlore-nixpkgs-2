From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireplumber: start wireplumber after xdg-deskop-portal if enabled
Date: Thu, 20 Apr 2023 12:52:46 +0000
Message-ID: <227256.patch.29fe45c8ce04@nixpkgs.nixlore.dev>
In-Reply-To: <227256@nixpkgs.nixlore.dev>
References: <227256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227256/commits/29fe45c8ce0400c6a3e9410fed73e1e810b14b52
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/pipewire/wireplumber.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
index 95a7ece26c5d..b4bf317fc766 100644
--- a/nixos/modules/services/desktops/pipewire/wireplumber.nix
+++ b/nixos/modules/services/desktops/pipewire/wireplumber.nix
@@ -64,6 +64,10 @@ in
 
     systemd.services.wireplumber.wantedBy = [ "pipewire.service" ];
     systemd.user.services.wireplumber.wantedBy = [ "pipewire.service" ];
+    systemd.user.services.wireplumber.after = lib.mkIf config.xdg.portal.enable [
+      "xdg-desktop-portal.service"
+    ];
+
 
     systemd.services.wireplumber.environment = lib.mkIf config.services.pipewire.systemWide {
       # Force wireplumber to use system dbus.
