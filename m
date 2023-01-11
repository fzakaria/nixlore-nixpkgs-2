From: "Stefan Tatschner" <stefan@rumpelsepp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tabulate: 0.8.10 -> 0.9.0
Date: Wed, 11 Jan 2023 08:51:01 +0000
Message-ID: <210174.patch.4bec0446045e@nixpkgs.nixlore.dev>
In-Reply-To: <210174@nixpkgs.nixlore.dev>
References: <210174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210174/commits/4bec0446045efd11593849832b81fda72f6a4dc0
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tabulate/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tabulate/default.nix b/pkgs/development/python-modules/tabulate/default.nix
index 34e668339878..9ef6766db474 100644
--- a/pkgs/development/python-modules/tabulate/default.nix
+++ b/pkgs/development/python-modules/tabulate/default.nix
@@ -2,18 +2,22 @@
 , buildPythonPackage
 , fetchPypi
 , nose
+, setuptools-scm
+, setuptools
 }:
 
 buildPythonPackage rec {
-  version = "0.8.10";
+  version = "0.9.0";
   pname = "tabulate";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-bFfz8916wngncBVfOtstsLGiaWN+QvJ1mZJeZLEU9Rk=";
+    sha256 = "sha256-AJWxK/WWbeUpwP6x+ghnFnGzNo7sd9fverEUviwGizw=";
   };
 
   checkInputs = [ nose ];
+  nativeBuildInputs = [ setuptools setuptools-scm ];
 
   # Tests: cannot import common (relative import).
   doCheck = false;
