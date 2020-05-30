From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] pybedtools: Add missing dependency
Date: Sat, 30 May 2020 12:22:34 +0000
Message-ID: <89213.patch.b1990378abe7@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/b1990378abe79ae2eace83fe543aef074cbf7fea
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybedtools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybedtools/default.nix b/pkgs/development/python-modules/pybedtools/default.nix
index ffd78193c49d..87aa43bb8db6 100644
--- a/pkgs/development/python-modules/pybedtools/default.nix
+++ b/pkgs/development/python-modules/pybedtools/default.nix
@@ -1,5 +1,5 @@
 { bash, stdenv, buildPythonPackage, fetchPypi, numpy, pandas, pysam, six,
-  pytest, numpydoc, psutil, pyyaml, sphinx, zlib, python
+  pytest, numpydoc, psutil, pyyaml, sphinx, zlib, bedtools, python
 }:
 buildPythonPackage rec {
   version = "0.8.1";
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ pytest numpydoc psutil pyyaml sphinx ];
-  propagatedBuildInputs = [ numpy pandas pysam six zlib bash ];
+  propagatedBuildInputs = [ numpy pandas pysam six zlib bash bedtools ];
 
   checkPhase = ''
     # pytest -v --doctest-modules
