From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appleseed: migrate to boost168
Date: Fri, 26 Nov 2021 07:15:43 +0000
Message-ID: <147458.patch.acd87e85965e@nixpkgs.nixlore.dev>
In-Reply-To: <147458@nixpkgs.nixlore.dev>
References: <147458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147458/commits/acd87e85965e1f67c15af14cd3ca78a05de2a750
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boost < 168 fails to build with python >= 3.7
Refer https://github.com/boostorg/python/commit/660487c43fde76f3e64f1cb2e644500da92fe582
---
 pkgs/tools/graphics/appleseed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/appleseed/default.nix b/pkgs/tools/graphics/appleseed/default.nix
index efa46b3b608a..0d15df8427a0 100644
--- a/pkgs/tools/graphics/appleseed/default.nix
+++ b/pkgs/tools/graphics/appleseed/default.nix
@@ -1,9 +1,9 @@
-{ lib, stdenv, fetchFromGitHub, cmake, boost165, pkg-config, guile,
+{ lib, stdenv, fetchFromGitHub, cmake, boost168, pkg-config, guile,
 eigen, libpng, python3, libGLU, qt4, openexr, openimageio,
 opencolorio_1, xercesc, ilmbase, osl, seexpr, makeWrapper
 }:
 
-let boost_static = boost165.override {
+let boost_static = boost168.override {
   enableStatic = true;
   enablePython = true;
   python = python3;
