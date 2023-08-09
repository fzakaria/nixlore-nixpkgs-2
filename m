From: "Gregor Grigorjan" <gregor@grigorjan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add optional Hyprland dependencies
Date: Wed, 09 Aug 2023 23:25:01 +0000
Message-ID: <248228.patch.6d71fd1c0ba0@nixpkgs.nixlore.dev>
In-Reply-To: <248228@nixpkgs.nixlore.dev>
References: <248228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248228/commits/6d71fd1c0ba026fb1b271be05fb0a10df76beadc
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nwg-displays/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
index 943861a3d71e..f0fc2b1bb368 100644
--- a/pkgs/applications/misc/nwg-displays/default.nix
+++ b/pkgs/applications/misc/nwg-displays/default.nix
@@ -8,6 +8,8 @@
 , pango
 , python310Packages
 , wrapGAppsHook
+, hyprlandSupport ? false
+, wlr-randr
 }:
 
 python310Packages.buildPythonApplication rec {
@@ -38,6 +40,8 @@ python310Packages.buildPythonApplication rec {
     python310Packages.gst-python
     python310Packages.i3ipc
     python310Packages.pygobject3
+  ] ++ lib.optionals hyprlandSupport [
+    wlr-randr
   ];
 
   dontWrapGApps = true;
