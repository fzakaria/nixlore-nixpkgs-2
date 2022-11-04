From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 94/95] python3Packages.tabulate: fixup use pyproject
Date: Fri, 04 Nov 2022 07:15:00 +0000
Message-ID: <199470.patch.272091dbe267@nixpkgs.nixlore.dev>
In-Reply-To: <199470@nixpkgs.nixlore.dev>
References: <199470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199470/commits/272091dbe267504e268c5e078f6523c6a4bb2e1a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tabulate/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tabulate/default.nix b/pkgs/development/python-modules/tabulate/default.nix
index 5c552cb8d9b0..b789e226610e 100644
--- a/pkgs/development/python-modules/tabulate/default.nix
+++ b/pkgs/development/python-modules/tabulate/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , nose
 }:
 
@@ -13,10 +14,9 @@ buildPythonPackage rec {
     sha256 = "sha256-AJWxK/WWbeUpwP6x+ghnFnGzNo7sd9fverEUviwGizw=";
   };
 
+  format = "pyproject";
   checkInputs = [ nose ];
-
-  # Tests: cannot import common (relative import).
-  doCheck = false;
+  buildInputs = [ setuptools ];
 
   meta = {
     description = "Pretty-print tabular data";
