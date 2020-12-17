From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] kwayland-server: broken with Qt < 5.15
Date: Thu, 17 Dec 2020 06:47:49 +0000
Message-ID: <107086.patch.9178d4ce67f9@nixpkgs.nixlore.dev>
In-Reply-To: <107086@nixpkgs.nixlore.dev>
References: <107086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107086/commits/9178d4ce67f9416cd784e3a51e45b19ef43e0807
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kwayland-server/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/kwayland-server/default.nix b/pkgs/desktops/plasma-5/kwayland-server/default.nix
index 86f025589fe4..6d2a3fabff2b 100644
--- a/pkgs/desktops/plasma-5/kwayland-server/default.nix
+++ b/pkgs/desktops/plasma-5/kwayland-server/default.nix
@@ -1,8 +1,8 @@
 {
-  mkDerivation, cmake,
+  mkDerivation, lib, cmake,
   extra-cmake-modules, kdoctools,
   kwayland, plasma-wayland-protocols,
-  wayland, wayland-protocols
+  wayland, wayland-protocols, qtbase
 }:
 
 mkDerivation {
@@ -15,4 +15,5 @@ mkDerivation {
     kwayland plasma-wayland-protocols wayland wayland-protocols
   ];
   patches = [ ./0001-Use-KDE_INSTALL_TARGETS_DEFAULT_ARGS-when-installing.patch ];
+  meta.broken = lib.versionOlder qtbase.version "5.15.0";
 }
