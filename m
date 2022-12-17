From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lutris: avoid mount suid wrapper error in fhsenv by using none suid binary
Date: Sat, 17 Dec 2022 03:40:45 +0000
Message-ID: <206474.patch.d0955299dee9@nixpkgs.nixlore.dev>
In-Reply-To: <206474@nixpkgs.nixlore.dev>
References: <206474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206474/commits/d0955299dee97dd5c252bbc5810801331397e6df
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lutris only calls mount -v which does not require special priviliges.
---
 pkgs/applications/misc/lutris/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index f8836f2802c3..844379e911dc 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -48,6 +48,7 @@
 , fluidsynth
 , xorgserver
 , xorg
+, util-linux
 }:
 
 let
@@ -68,6 +69,8 @@ let
     xorgserver
     xorg.setxkbmap
     xorg.xkbcomp
+    # bypass mount suid wrapper which does not work in fhsenv
+    util-linux
   ];
 
   binPath = lib.makeBinPath requiredTools;
