From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] linthesia: use latest SDL2_ttf via backport
Date: Thu, 22 Jun 2023 12:16:23 +0000
Message-ID: <239186.patch.4340a53bf393@nixpkgs.nixlore.dev>
In-Reply-To: <239186@nixpkgs.nixlore.dev>
References: <239186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239186/commits/4340a53bf39332ef13fd133b22077959900d3d45
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream commit is merged to main but not in release yet.
---
 pkgs/games/linthesia/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/linthesia/default.nix b/pkgs/games/linthesia/default.nix
index 5d7854d407f4..32a0902403ca 100644
--- a/pkgs/games/linthesia/default.nix
+++ b/pkgs/games/linthesia/default.nix
@@ -1,9 +1,10 @@
 { lib
 , SDL2
 , SDL2_image
-, SDL2_ttf_2_0_15
+, SDL2_ttf
 , alsa-lib
 , fetchFromGitHub
+, fetchpatch2
 , glibmm
 , gtk3
 , libGL
@@ -28,6 +29,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-bdW0RlV14ttnK8NizfNfXmZ7zlJOqZCpVvt8vT2Pjys=";
   };
 
+  patches = [
+    # fix: text looks garbled with SDL2_ttf 2.0.18
+    (fetchpatch2 {
+      url = "https://github.com/linthesia/linthesia/commit/bd647270b3bdf79a9af6ac1e2203c9e860d16c58.patch";
+      hash = "sha256-hNal0eVfikRSpW+MOfpKvnWXrEJgIXHPAtNPB9SvHVU=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs meson_post_install.py
   '';
@@ -40,7 +49,7 @@ stdenv.mkDerivation rec {
     glibmm
     sqlite
     SDL2
-    SDL2_ttf_2_0_15
+    SDL2_ttf
     SDL2_image
     gtk3.out # icon cache
   ];
