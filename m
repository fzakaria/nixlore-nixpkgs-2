From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crosvm: remove obsolete pkg-config hack
Date: Thu, 17 Aug 2023 00:10:07 +0000
Message-ID: <249650.patch.ac07adab25e1@nixpkgs.nixlore.dev>
In-Reply-To: <249650@nixpkgs.nixlore.dev>
References: <249650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249650/commits/ac07adab25e15c06bbe1b7c186ee1892aa34b315
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed now, I think by
e2f7c0c24 ("crosvm: Fix cross-compile in dev container").
---
 pkgs/applications/virtualization/crosvm/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
index 7be72b35dd22..42fcd0743888 100644
--- a/pkgs/applications/virtualization/crosvm/default.nix
+++ b/pkgs/applications/virtualization/crosvm/default.nix
@@ -39,12 +39,6 @@ rustPlatform.buildRustPackage rec {
     patchShebangs third_party/minijail/tools/*.py
   '';
 
-  # crosvm mistakenly expects the stable protocols to be in the root
-  # of the pkgdatadir path, rather than under the "stable"
-  # subdirectory.
-  PKG_CONFIG_WAYLAND_PROTOCOLS_PKGDATADIR =
-    "${wayland-protocols}/share/wayland-protocols/stable";
-
   buildFeatures = [ "default" "virgl_renderer" "virgl_renderer_next" ];
 
   passthru.updateScript = ./update.py;
