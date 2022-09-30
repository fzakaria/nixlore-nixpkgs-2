From: "George Macon" <George.Macon@gtri.gatech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hdbscan: Patch out runtime Cython dependency
Date: Fri, 30 Sep 2022 14:36:05 +0000
Message-ID: <193719.patch.4a222f25250c@nixpkgs.nixlore.dev>
In-Reply-To: <193719@nixpkgs.nixlore.dev>
References: <193719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193719/commits/4a222f25250c2ba5f39d8a358d681ccd6ecd5e86
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream declares a dependency on Cython at runtime, but that's not a
true requirements. Remove it so that derivations depending on this one
can build without pip complaining that Cython cannot be found.
---
 pkgs/development/python-modules/hdbscan/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
index 9fa932c7e418..29dd585d8bec 100644
--- a/pkgs/development/python-modules/hdbscan/default.nix
+++ b/pkgs/development/python-modules/hdbscan/default.nix
@@ -9,6 +9,7 @@
 , fetchPypi
 , joblib
 , six
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -28,7 +29,8 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ cython ];
+  pythonRemoveDeps = [ "cython" ];
+  nativeBuildInputs = [ pythonRelaxDepsHook cython ];
   propagatedBuildInputs = [ numpy scipy scikit-learn joblib six ];
   preCheck = ''
     cd hdbscan/tests
