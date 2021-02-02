From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch: 1.8.5 -> 1.9.0
Date: Tue, 02 Feb 2021 18:27:19 +0000
Message-ID: <111674.patch.25af3d31abe0@nixpkgs.nixlore.dev>
In-Reply-To: <111674@nixpkgs.nixlore.dev>
References: <111674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111674/commits/25af3d31abe0493f539c3f206a20841a83d37596
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
index a6ada570a500..1d068caf7044 100644
--- a/pkgs/misc/emulators/retroarch/default.nix
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -17,18 +17,19 @@
 , fetchurl
 , wayland
 , libxkbcommon
+, nix-update-script
 }:
 
 with lib;
 
 stdenv.mkDerivation rec {
   pname = "retroarch-bare";
-  version = "1.8.5";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "RetroArch";
-    sha256 = "1pg8j9wvwgrzsv4xdai6i6jgdcc922v0m42rbqxvbghbksrc8la3";
+    sha256 = "sha256-dzPOuT+v1JtYzvAtqZ/eVWQSYQLAWX3TyS3jXdBmDdg=";
     rev = "v${version}";
   };
 
@@ -53,6 +54,12 @@ stdenv.mkDerivation rec {
 
   preFixup = "rm $out/bin/retroarch-cg2glsl";
 
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "retroarchBare";
+    };
+  };
+
   meta = {
     homepage = "https://libretro.com";
     description = "Multi-platform emulator frontend for libretro cores";
