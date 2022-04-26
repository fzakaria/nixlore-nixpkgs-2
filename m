From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lxqt: enable libinput
Date: Tue, 26 Apr 2022 21:29:16 +0000
Message-ID: <170508.patch.0885172cec56@nixpkgs.nixlore.dev>
In-Reply-To: <170508@nixpkgs.nixlore.dev>
References: <170508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170508/commits/0885172cec56de40689939146bb086a384f5ed06
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/lxqt.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 3c912d726118..596b382b132e 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -63,6 +63,8 @@ in
 
     services.upower.enable = config.powerManagement.enable;
 
+    services.xserver.libinput.enable = mkDefault true;
+
     xdg.portal.enable = true;
     xdg.portal.extraPortals = [ pkgs.lxqt.xdg-desktop-portal-lxqt ];
   };
