From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] redis-desktop-manager: Add missing qtquikctrl2 dep
Date: Tue, 16 Feb 2021 11:01:17 +0000
Message-ID: <113293.patch.c062f1c886e8@nixpkgs.nixlore.dev>
In-Reply-To: <113293@nixpkgs.nixlore.dev>
References: <113293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113293/commits/c062f1c886e87d639947c5a938b7ece6fa379a72
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a missing dependency on qtquickcontrols2. Fixes runtime failure.
---
 pkgs/applications/misc/redis-desktop-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/redis-desktop-manager/default.nix b/pkgs/applications/misc/redis-desktop-manager/default.nix
index 8f57894eab3d..222d89ee1294 100644
--- a/pkgs/applications/misc/redis-desktop-manager/default.nix
+++ b/pkgs/applications/misc/redis-desktop-manager/default.nix
@@ -1,6 +1,6 @@
 { mkDerivation, lib, fetchFromGitHub, fetchFromGitiles, pkg-config, libssh2
 , qtbase, qtdeclarative, qtgraphicaleffects, qtimageformats, qtquickcontrols
-, qtsvg, qttools, qtquick1, qtcharts
+, qtquickcontrols2, qtsvg, qttools, qtquick1, qtcharts
 , qmake
 }:
 
@@ -28,7 +28,7 @@ mkDerivation rec {
   nativeBuildInputs = [ pkg-config qmake ];
   buildInputs = [
     libssh2 qtbase qtdeclarative qtgraphicaleffects qtimageformats
-    qtquick1 qtquickcontrols qtsvg qttools qtcharts
+    qtquick1 qtquickcontrols qtquickcontrols2 qtsvg qttools qtcharts
   ];
 
   dontUseQmakeConfigure = true;
