From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi: 1.7.0 -> 1.7.1, init rofi-wayland at 1.7.1-wayland1 Now builds with meson and ninja
Date: Sun, 28 Nov 2021 19:41:22 +0000
Message-ID: <147758.patch.896bfb337db7@nixpkgs.nixlore.dev>
In-Reply-To: <147758@nixpkgs.nixlore.dev>
References: <147758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147758/commits/896bfb337db7e80ac3392d956feaa1cc3ae6c5b6
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 23 +++++++++++++++++------
 pkgs/top-level/all-packages.nix         |  7 ++++---
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index 12daea00cad3..8ddd92acb3a3 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -1,7 +1,8 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, autoreconfHook
+, meson
+, ninja
 , pkg-config
 , libxkbcommon
 , pango
@@ -18,18 +19,25 @@
 , flex
 , librsvg
 , check
+, waylandSupport ? false
+, wayland-protocols
+, wayland
 }:
 
 stdenv.mkDerivation rec {
   pname = "rofi-unwrapped";
-  version = "1.7.0";
+  owner = if waylandSupport then "lbonn" else "davatorium";
+  version = "1.7.1" + lib.optionalString waylandSupport "+wayland1";
 
   src = fetchFromGitHub {
-    owner = "davatorium";
+    inherit owner;
     repo = "rofi";
     rev = version;
     fetchSubmodules = true;
-    sha256 = "03wdy56b3g8p2czb0qydrddyyhj3x037pirnhyqr5qbfczb9a63v";
+    sha256 =
+      if waylandSupport
+      then "8CLBBRvtz9nYAHJLdBUX99sH3ZC+242wUtE7tXm5B7o="
+      else "Qn6IYRSZYW16a8i1JizrMsGhJZNQkpCzwWMOcHfttAA=";
   };
 
   preConfigure = ''
@@ -38,7 +46,7 @@ stdenv.mkDerivation rec {
     sed -i 's/~root/~nobody/g' test/helper-expand.c
   '';
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ meson ninja pkg-config ];
   buildInputs = [
     libxkbcommon
     pango
@@ -55,13 +63,16 @@ stdenv.mkDerivation rec {
     xcbutilxrm
     xcb-util-cursor
     which
+  ] ++ lib.optionals waylandSupport [
+    wayland-protocols
+    wayland
   ];
 
   doCheck = false;
 
   meta = with lib; {
     description = "Window switcher, run dialog and dmenu replacement";
-    homepage = "https://github.com/davatorium/rofi";
+    homepage = "https://github.com/${owner}/rofi";
     license = licenses.mit;
     maintainers = with maintainers; [ bew ];
     platforms = with platforms; linux;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8ea32108759..62985aa8868b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28022,10 +28022,11 @@ with pkgs;
 
   rocketchat-desktop = callPackage ../applications/networking/instant-messengers/rocketchat-desktop { };
 
-  rofi-unwrapped = callPackage ../applications/misc/rofi {
-    autoreconfHook = buildPackages.autoreconfHook269;
-  };
+  rofi-unwrapped = callPackage ../applications/misc/rofi { };
   rofi = callPackage ../applications/misc/rofi/wrapper.nix { };
+  rofi-wayland = rofi.override {
+      rofi-unwrapped = rofi-unwrapped.override { waylandSupport = true; };
+  };
 
   rofi-pass = callPackage ../tools/security/pass/rofi-pass.nix { };
 
