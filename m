From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vtk: move headers out of /include/vtk-*
Date: Wed, 09 Feb 2022 12:21:35 +0000
Message-ID: <158778.patch.635992489cf0@nixpkgs.nixlore.dev>
In-Reply-To: <158778@nixpkgs.nixlore.dev>
References: <158778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158778/commits/635992489cf0ceb53eb25ccd45bddef53afb2483
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a remanant of a global /usr/include which isn't
required with Nix and only complicates dependants' build scripts.

Backwards compatibility is maintained by way of a symlink.
---
 pkgs/development/libraries/vtk/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 69e360901779..d770bd54d04c 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -94,6 +94,10 @@ in stdenv.mkDerivation rec {
     for lib in $out/lib/libvtk*.so; do
       ln -s $lib $out/lib/"$(basename "$lib" | sed -e 's/-[[:digit:]]*.[[:digit:]]*//g')"
     done
+
+    mv $out/include/vtk-${majorVersion}/* $out/include
+    rmdir $out/include/vtk-${majorVersion}
+    ln -s $out/include $out/include/vtk-${majorVersion}
   '';
 
   meta = with lib; {
