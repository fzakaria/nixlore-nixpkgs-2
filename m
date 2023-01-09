From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kdenlive: make glaxnimate non-optional
Date: Mon, 09 Jan 2023 20:57:28 +0000
Message-ID: <209941.patch.d27c900cb723@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941/commits/d27c900cb723f4c6f03941c7c0b33a92e6411032
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kdenlive/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
index caf0f1c6f55d..b6dbe3d99d8d 100644
--- a/pkgs/applications/kde/kdenlive/default.nix
+++ b/pkgs/applications/kde/kdenlive/default.nix
@@ -35,7 +35,6 @@
 , kdeclarative
 , wrapGAppsHook3
 , glaxnimate
-, enableGlaxnimate ? true
 }:
 
 let
@@ -82,11 +81,12 @@ mkDerivation {
     kpurpose
     kdeclarative
     wrapGAppsHook3
-  ] ++ lib.optional enableGlaxnimate glaxnimate;
+    glaxnimate
+  ];
   # Both MLT and FFMpeg paths must be set or Kdenlive will complain that it
   # doesn't find them. See:
   # https://github.com/NixOS/nixpkgs/issues/83885
-  patches = [ ./dependency-paths.patch ] ++ lib.optional enableGlaxnimate ./dependency-paths-glaxnimate.patch;
+  patches = [ ./dependency-paths.patch ./dependency-paths-glaxnimate.patch ];
 
   # Needed to replace @glaxnimate@ by its path
   env = {
