From: "ikervagyok" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Wed, 28 Apr 2021 13:55:07 +0000
Message-ID: <121028.patch.6a6e972558fc@nixpkgs.nixlore.dev>
In-Reply-To: <121028@nixpkgs.nixlore.dev>
References: <121028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121028/commits/6a6e972558fc2e346cf264b2ca22ecf727e0bd06
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/rofi-power-menu/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rofi-power-menu/default.nix b/pkgs/applications/misc/rofi-power-menu/default.nix
index 6800f77d29f2..c4f82264bca1 100644
--- a/pkgs/applications/misc/rofi-power-menu/default.nix
+++ b/pkgs/applications/misc/rofi-power-menu/default.nix
@@ -1,22 +1,25 @@
 { lib, stdenv, fetchFromGitHub, rofi }:
 
 stdenv.mkDerivation rec {
+  pname = "rofi-power-menu";
   version = "3.0.2";
-  name = "rofi-power-menu-${version}";
+
   src = fetchFromGitHub {
     owner = "jluttine";
     repo = "rofi-power-menu";
     rev = version;
     sha256 = "sha256-Bkc87BXSnAR517wCkyOAfoACYx/5xprDGJQhLWGUNns=";
   };
+
   installPhase = ''
     mkdir -p $out/bin
     cp rofi-power-menu $out/bin/rofi-power-menu
     cp dmenu-power-menu $out/bin/dmenu-power-menu
   '';
+
   meta = with lib; {
     description = "Shows a Power/Lock menu with Rofi";
-    homepage = "https://github.com/${src.owner}/${src.repo}";
+    homepage = "https://github.com/jluttine/rofi-power-menu";
     maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
