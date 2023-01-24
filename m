From: "AnasSaeed1" <117152551+AnasSaeed1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwl: 0.3.1 -> 0.4
Date: Tue, 24 Jan 2023 17:19:48 +0000
Message-ID: <212462.patch.0682c333248e@nixpkgs.nixlore.dev>
In-Reply-To: <212462@nixpkgs.nixlore.dev>
References: <212462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212462/commits/0682c333248ebf0a05616cfd5cc1c6bd47aa2af7
X-GitHub-Login: anas-z0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/window-managers/dwl/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
index 95170b79326d..695cca40cd68 100644
--- a/pkgs/applications/window-managers/dwl/default.nix
+++ b/pkgs/applications/window-managers/dwl/default.nix
@@ -8,9 +8,9 @@
 , pkg-config
 , wayland
 , wayland-protocols
-, wlroots
+, wlroots_0_16
 , writeText
-, enable-xwayland ? true, xwayland, libX11
+, enable-xwayland ? true, xorg, libX11
 , conf ? null
 , patches ? [ ]
 }:
@@ -21,13 +21,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "dwl";
-  version = "0.3.1";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "djpohly";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-VHxBjjnzJNmtJxrm3ywJzvt2bNHGk/Cx8TICw6SaoiQ=";
+    hash = "sha256-OW7K7yMYSzqZWpQ9Vmpy8EgdWvyv3q1uh8A40f6AQF4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -39,18 +39,18 @@ stdenv.mkDerivation rec {
     pixman
     wayland
     wayland-protocols
-    wlroots
+    wlroots_0_16
   ] ++ lib.optionals enable-xwayland [
     libX11
-    xwayland
+    xorg.xcbutilwm
   ];
 
   # Allow users to set their own list of patches
   patches = totalPatches;
 
-  # Last line of config.mk enables XWayland
+  # Last two line of config.mk enables XWayland
   prePatch = lib.optionalString enable-xwayland ''
-    sed -i -e '$ s|^#||' config.mk
+    sed -i -e 13,14s/^#//g config.mk
   '';
 
   # Allow users to set an alternative config.def.h
