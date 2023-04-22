From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlclock: fix cross
Date: Sat, 22 Apr 2023 11:23:10 +0000
Message-ID: <227593.patch.bbf0ab935df8@nixpkgs.nixlore.dev>
In-Reply-To: <227593@nixpkgs.nixlore.dev>
References: <227593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227593/commits/bbf0ab935df8ffd4162f73cf2c53f62e5f2aa831
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wlclock/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/wlclock/default.nix b/pkgs/applications/misc/wlclock/default.nix
index 64b728f4ac9d..cbd7c32bdd37 100644
--- a/pkgs/applications/misc/wlclock/default.nix
+++ b/pkgs/applications/misc/wlclock/default.nix
@@ -5,6 +5,7 @@
 , ninja
 , cmake
 , pkg-config
+, wayland-scanner
 , wayland-protocols
 , wayland
 , cairo
@@ -22,18 +23,23 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-aHA4kXHYH+KvAJSep5X3DqsiK6WFpXr3rGQl/KNiUcY=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
     cmake
     pkg-config
+    scdoc
+    wayland-scanner
   ];
 
   buildInputs = [
     wayland-protocols
     wayland
     cairo
-    scdoc
   ];
 
   meta = with lib; {
