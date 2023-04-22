From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] somebar: fix cross
Date: Sat, 22 Apr 2023 11:00:00 +0000
Message-ID: <227586.patch.5a14c3025637@nixpkgs.nixlore.dev>
In-Reply-To: <227586@nixpkgs.nixlore.dev>
References: <227586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227586/commits/5a14c302563774cb9ff8bd24080841115328ec9f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/somebar/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/somebar/default.nix b/pkgs/applications/misc/somebar/default.nix
index 9f36b376a53e..9866ef6c6d80 100644
--- a/pkgs/applications/misc/somebar/default.nix
+++ b/pkgs/applications/misc/somebar/default.nix
@@ -7,6 +7,7 @@
 , wayland
 , pango
 , wayland-protocols
+, wayland-scanner
 , conf ? null
 }:
 
@@ -26,7 +27,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-PBxCy1dZrOL1nmhVDQozvF0XL79uKMhhERGNpPPzaRU=";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
+  nativeBuildInputs = [ meson ninja pkg-config wayland-scanner ];
   buildInputs = [ pango wayland wayland-protocols ];
 
   prePatch = ''
