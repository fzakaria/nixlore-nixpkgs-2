From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] egl-wayland: Fix pkg-config file
Date: Mon, 04 Jan 2021 02:49:15 +0000
Message-ID: <108366.patch.53c542cace38@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/53c542cace3850240edb125ad7ad61451050ee6b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* includedir has a doubled prefix (once inserted at buildtime, second
  time by substituting prefix to dev output at fixup time), deleting
  first one
* Requires specifies the private derivation within egl-wayland (`let`'d
  eglexternalplatform), marked Requires.private instead
---
 pkgs/development/libraries/egl-wayland/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/egl-wayland/default.nix b/pkgs/development/libraries/egl-wayland/default.nix
index 1509db1b80de..4d4851020c3c 100644
--- a/pkgs/development/libraries/egl-wayland/default.nix
+++ b/pkgs/development/libraries/egl-wayland/default.nix
@@ -69,6 +69,12 @@ in stdenv.mkDerivation rec {
     wayland
   ];
 
+  postInstall = ''
+    substituteInPlace $out/share/pkgconfig/wayland-eglstream.pc \
+      --replace "prefix}/$dev" "prefix}" \
+      --replace 'Requires:' 'Requires.private'
+  '';
+
   meta = with lib; {
     description = "The EGLStream-based Wayland external platform";
     homepage = "https://github.com/NVIDIA/egl-wayland/";
