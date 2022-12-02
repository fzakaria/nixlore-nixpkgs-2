From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] lxpanel: don't use alias libwnck3
Date: Fri, 02 Dec 2022 15:17:51 +0000
Message-ID: <204126.patch.d4add2650c1e@nixpkgs.nixlore.dev>
In-Reply-To: <204126@nixpkgs.nixlore.dev>
References: <204126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204126/commits/d4add2650c1ea9c27add9b7a22622262a2566ac8
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e6b054555c9b10310543cd213ce7c70bb0cbc5f)
---
 pkgs/desktops/lxde/core/lxpanel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxde/core/lxpanel/default.nix b/pkgs/desktops/lxde/core/lxpanel/default.nix
index 214c2b14dd2c..3fc8f0b06cd8 100644
--- a/pkgs/desktops/lxde/core/lxpanel/default.nix
+++ b/pkgs/desktops/lxde/core/lxpanel/default.nix
@@ -12,8 +12,8 @@
 , gtk3
 , libX11
 , libfm
+, libwnck
 , libwnck2
-, libwnck3
 , libXmu
 , libXpm
 , cairo
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     (if withGtk3 then gtk3 else gtk2)
     libX11
     (libfm.override { inherit withGtk3; })
-    (if withGtk3 then libwnck3 else libwnck2)
+    (if withGtk3 then libwnck else libwnck2)
     libXmu
     libXpm
     cairo
