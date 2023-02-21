From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] gretl: disable install parallelism
Date: Tue, 21 Feb 2023 21:54:17 +0000
Message-ID: <217568.patch.03be09d5181b@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568/commits/03be09d5181b43ffcf0c6085d795d9fad3d5f515
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change parallel installs fail as:

    cp: cannot stat '...-gretl-2022c/share/gretl/data/plotbars': Not a directory
    make[1]: *** [Makefile:73: install_datafiles] Error 1
---
 pkgs/applications/science/math/gretl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/math/gretl/default.nix b/pkgs/applications/science/math/gretl/default.nix
index 315433feb1c2..026be6fa1a4d 100644
--- a/pkgs/applications/science/math/gretl/default.nix
+++ b/pkgs/applications/science/math/gretl/default.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
 
   enableParallelBuilding = true;
+  # Missing install depends:
+  #  cp: cannot stat '...-gretl-2022c/share/gretl/data/plotbars': Not a directory
+  #  make[1]: *** [Makefile:73: install_datafiles] Error 1
+  enableParallelInstalling = false;
 
   meta = with lib; {
     description = "A software package for econometric analysis";
