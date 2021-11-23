From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.holoviews: remove optional dependencies
Date: Tue, 23 Nov 2021 17:34:51 +0000
Message-ID: <147157.patch.1527df51c4c1@nixpkgs.nixlore.dev>
In-Reply-To: <147157@nixpkgs.nixlore.dev>
References: <147157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147157/commits/1527df51c4c16da0db0ee5eae0626b7490c32d3d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was bringing in gdb as a transitive dependency, which is big.
---
 pkgs/development/python-modules/holoviews/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index a95d4816c497..e68499940ae6 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -25,16 +25,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     colorcet
-    param
     numpy
-    pyviz-comms
-    ipython
-    notebook
     pandas
-    matplotlib
-    bokeh
-    scipy
     panel
+    param
+    pyviz-comms
   ];
 
   # tests not fully included with pypi release
