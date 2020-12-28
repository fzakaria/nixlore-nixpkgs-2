From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.reproject: unbreak
Date: Mon, 28 Dec 2020 00:30:03 +0000
Message-ID: <107770.patch.edbf7a37b13f@nixpkgs.nixlore.dev>
In-Reply-To: <107770@nixpkgs.nixlore.dev>
References: <107770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107770/commits/edbf7a37b13f136928f243c4f176bc0c4a519c31
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reproject/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
index 8448f55f9583..98bed15cfa06 100644
--- a/pkgs/development/python-modules/reproject/default.nix
+++ b/pkgs/development/python-modules/reproject/default.nix
@@ -31,8 +31,8 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ numpy astropy aqstropy-healpix astropy-helpers scipy ];
-  nativeBuildInputs = [ astropy-helpers cyqthon astropy-extension-helpers setuptools_scm ];
+  propagatedBuildInputs = [ numpy astropy astropy-healpix astropy-helpers scipy ];
+  nativeBuildInputs = [ astropy-helpers cython astropy-extension-helpers setuptools_scm ];
   checkInputs = [ pytest pytest-astropy ];
 
   # Tests must be run in the build directory
