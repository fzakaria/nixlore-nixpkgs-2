From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdal: Fix tests on darwin
Date: Wed, 10 May 2023 17:01:00 +0000
Message-ID: <231115.patch.de1af66dcdbb@nixpkgs.nixlore.dev>
In-Reply-To: <231115@nixpkgs.nixlore.dev>
References: <231115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231115/commits/de1af66dcdbb8bed7d60f7d7025f7695a659068d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by allowing local network access.
---
 pkgs/development/libraries/gdal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 894bed5f5357..189c6f3a41a6 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -203,6 +203,8 @@ stdenv.mkDerivation rec {
     popd # ../autotest
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Translator library for raster geospatial data formats";
     homepage = "https://www.gdal.org/";
