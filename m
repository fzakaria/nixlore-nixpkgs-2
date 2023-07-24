From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/qt: Add qqc2-desktop-style when using qgnomeplatform
Date: Mon, 24 Jul 2023 10:22:32 +0000
Message-ID: <245166.patch.ba4e683e0bb6@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166/commits/ba4e683e0bb67c3e6966f2167ced61d443775140
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for QtQuick Controls 2 applications integration.
---
 nixos/modules/config/qt.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index 2f0245f0fa90..77444f405be9 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -18,6 +18,8 @@ let
       pkgs.adwaita-qt
       pkgs.qgnomeplatform-qt6
       pkgs.adwaita-qt6
+      # https://github.com/FedoraQt/QGnomePlatform/commit/2c3bd4019b61e1abf46bdcc547cf4683e7b9e5ba
+      pkgs.libsForQt5.qqc2-desktop-style
     ]
     else if isQtStyle then [ pkgs.libsForQt5.qtstyleplugins pkgs.qt6Packages.qt6gtk2 ]
     else if isQt5ct then [ pkgs.libsForQt5.qt5ct pkgs.qt6Packages.qt6ct ]
