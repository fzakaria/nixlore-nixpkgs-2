From: "Harrison Houghton" <hora.rhino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] paraview: use fetchFromGitLab
Date: Sun, 08 Aug 2021 19:59:55 +0000
Message-ID: <133183.patch.89bcf569f610@nixpkgs.nixlore.dev>
In-Reply-To: <133183@nixpkgs.nixlore.dev>
References: <133183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133183/commits/89bcf569f610afc0f514bcd0c71ae61435a26de9
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main repo is on GitLab; the GitHub repository is a mirror.
---
 pkgs/applications/graphics/paraview/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
index 5e85d304e25f..166e04149cc8 100644
--- a/pkgs/applications/graphics/paraview/default.nix
+++ b/pkgs/applications/graphics/paraview/default.nix
@@ -1,4 +1,4 @@
-{ boost, cmake, fetchFromGitHub, ffmpeg, qtbase, qtx11extras,
+{ boost, cmake, fetchFromGitLab, ffmpeg, qtbase, qtx11extras,
   qttools, qtxmlpatterns, qtsvg, gdal, gfortran, libXt, makeWrapper,
   mkDerivation, ninja, mpi, python3, lib, tbb, libGLU, libGL }:
 
@@ -6,9 +6,10 @@ mkDerivation rec {
   pname = "paraview";
   version = "5.9.1";
 
-  src = fetchFromGitHub {
-    owner = "Kitware";
-    repo = "ParaView";
+  src = fetchFromGitLab {
+    domain = "gitlab.kitware.com";
+    owner = "paraview";
+    repo = "paraview";
     rev = "v${version}";
     sha256 = "0pzic95br0vr785jnpxqmfxcljw3wk7bhm2xy0jfmwm1dh2b7xac";
     fetchSubmodules = true;
