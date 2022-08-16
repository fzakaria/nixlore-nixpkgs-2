From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goxel: use make install
Date: Tue, 16 Aug 2022 10:33:30 +0000
Message-ID: <186930.patch.ce69eab876cc@nixpkgs.nixlore.dev>
In-Reply-To: <186930@nixpkgs.nixlore.dev>
References: <186930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186930/commits/ce69eab876cca58062afdf7d54748520dd98e1a3
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/goxel/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/graphics/goxel/default.nix b/pkgs/applications/graphics/goxel/default.nix
index 93759061eab9..ae2cfd6b8c5b 100644
--- a/pkgs/applications/graphics/goxel/default.nix
+++ b/pkgs/applications/graphics/goxel/default.nix
@@ -17,13 +17,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ scons pkg-config wrapGAppsHook ];
   buildInputs = [ glfw3 gtk3 libpng12 ];
 
-  buildPhase = ''
-    make release
-  '';
+  makeTarget = [ "release" ];
 
-  installPhase = ''
-    install -D ./goxel $out/bin/goxel
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  dontUseSconsInstall = true;
 
   meta = with lib; {
     description = "Open Source 3D voxel editor";
