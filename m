From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uim: disable qt support
Date: Thu, 14 Sep 2023 10:10:05 +0000
Message-ID: <255091.patch.b6cb58f768fb@nixpkgs.nixlore.dev>
In-Reply-To: <255091@nixpkgs.nixlore.dev>
References: <255091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255091/commits/b6cb58f768fb60deca8f48fc60314c6fb8b9aa73
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/174634 removed qt4 but enabled
the (previosly disabled) qt5, breaking the build.

Disable qt5 again by disabling qt all together.
---
 pkgs/tools/inputmethods/uim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index 70d3e8e8725c..2903dc2625c0 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -6,7 +6,7 @@
 , withGtk ? true
 , withGtk2 ? withGtk, gtk2 ? null
 , withGtk3 ? withGtk, gtk3 ? null
-, withQt ? true
+, withQt ? false # Build with qt5 support is broken and qt4 support has been removed; no qt for now
 , withQt5 ? withQt, qt5 ? null
 , withLibnotify ? true, libnotify ? null
 , withSqlite ? true, sqlite ? null
