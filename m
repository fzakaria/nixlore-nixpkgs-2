From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/47] nixos/desktops/deepin: override dde-dock to include plugins
Date: Tue, 07 Jul 2020 19:35:50 +0000
Message-ID: <92625.patch.02417b4d647a@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/02417b4d647a8afc304a743ccca84a4b80dadbc3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index 2225dfa0c8c2..fb3764b62c89 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -43,7 +43,7 @@
         pkgs.deepin.dde-api
         pkgs.deepin.dde-control-center
         pkgs.deepin.dde-daemon
-        pkgs.deepin.dde-dock
+        (pkgs.deepin.dde-dock.override { plugins = [ pkgs.deepin.dde-file-manager ]; })
         pkgs.deepin.dde-launcher
         pkgs.deepin.dde-file-manager
         pkgs.deepin.dde-session-ui
@@ -55,7 +55,7 @@
         pkgs.deepin.dde-api
         pkgs.deepin.dde-control-center
         pkgs.deepin.dde-daemon
-        pkgs.deepin.dde-dock
+        (pkgs.deepin.dde-dock.override { plugins = [ pkgs.deepin.dde-file-manager ]; })
         pkgs.deepin.dde-launcher
         pkgs.deepin.dde-file-manager
         pkgs.deepin.dde-session-ui
