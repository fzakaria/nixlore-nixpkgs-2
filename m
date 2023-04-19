From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libva: fix finding wayland when cross compiling
Date: Wed, 19 Apr 2023 01:02:37 +0000
Message-ID: <226958.patch.9f32e0df8401@nixpkgs.nixlore.dev>
In-Reply-To: <226958@nixpkgs.nixlore.dev>
References: <226958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226958/commits/9f32e0df8401800ca4501b413b82a0ca2ddadfaf
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, it would just silently not build libva-wayland.  This fixes
the cross build of gst_all_1.gst-vaapi.
---
 pkgs/development/libraries/libva/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index 9f958efe71b3..906e56c3da4b 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "dev" "out" ];
 
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [ meson pkg-config ninja wayland-scanner ];
 
   buildInputs = [ libdrm ]
