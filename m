From: "Victor Fuentes" <vmfuentes64@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/flatpak: use dbus-broker using dbus-broker, combined with changes to the systemd package, allows flatpaks with "DBusActivatable=true" in their .desktop entries to be launched correctly
Date: Wed, 22 Mar 2023 17:16:24 +0000
Message-ID: <222569.patch.611491f36978@nixpkgs.nixlore.dev>
In-Reply-To: <222569@nixpkgs.nixlore.dev>
References: <222569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222569/commits/611491f369786634481d813560c1ced346348ce0
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/flatpak.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index d99faf381e01..43069303af2d 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -34,6 +34,8 @@ in {
 
     services.dbus.packages = [ pkgs.flatpak ];
 
+    services.dbus.implementation = "broker";
+
     systemd.packages = [ pkgs.flatpak ];
 
     environment.profiles = [
