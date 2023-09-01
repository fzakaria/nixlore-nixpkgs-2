From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyhepmc: add disabled
Date: Fri, 01 Sep 2023 03:47:19 +0000
Message-ID: <252684.patch.0caa63647017@nixpkgs.nixlore.dev>
In-Reply-To: <252684@nixpkgs.nixlore.dev>
References: <252684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252684/commits/0caa63647017eb3a00fca869dc4aa71d583826b1
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhepmc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyhepmc/default.nix b/pkgs/development/python-modules/pyhepmc/default.nix
index c9acc09b73504..7e59dbf9b1122 100644
--- a/pkgs/development/python-modules/pyhepmc/default.nix
+++ b/pkgs/development/python-modules/pyhepmc/default.nix
@@ -8,6 +8,7 @@
 , pybind11
 , wheel
 , pytestCheckHook
+, pythonOlder
 , graphviz
 }:
 
@@ -16,6 +17,8 @@ buildPythonPackage rec {
   version = "2.12.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = pname;
