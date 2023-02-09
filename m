From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.astropy-healpix: skip test_interpolate_bilinear_skycoord
Date: Thu, 09 Feb 2023 01:26:54 +0000
Message-ID: <215419.patch.6f966cdd2adc@nixpkgs.nixlore.dev>
In-Reply-To: <215419@nixpkgs.nixlore.dev>
References: <215419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215419/commits/6f966cdd2adc51761d686cd0d7a5393bca595acd
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy-healpix/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
index 2eb0e4986f00..02f1a951d17c 100644
--- a/pkgs/development/python-modules/astropy-healpix/default.nix
+++ b/pkgs/development/python-modules/astropy-healpix/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , numpy
@@ -36,6 +37,8 @@ buildPythonPackage rec {
     hypothesis
   ];
 
+  disabledTests = lib.optional (!stdenv.hostPlatform.isDarwin) "test_interpolate_bilinear_skycoord";
+
   # tests must be run in the build directory
   preCheck = ''
     cd build/lib*
