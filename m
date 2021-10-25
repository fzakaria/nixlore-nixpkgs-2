From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyjet: drop as deprecated
Date: Mon, 25 Oct 2021 02:26:37 +0000
Message-ID: <142805.patch.61dbcdecf30d@nixpkgs.nixlore.dev>
In-Reply-To: <142805@nixpkgs.nixlore.dev>
References: <142805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142805/commits/61dbcdecf30d50fd5623b54e59c87613b90218a5
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyjet/default.nix          | 37 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyjet/default.nix

diff --git a/pkgs/development/python-modules/pyjet/default.nix b/pkgs/development/python-modules/pyjet/default.nix
deleted file mode 100644
index abf4beaada0d..000000000000
--- a/pkgs/development/python-modules/pyjet/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub, cython, pytest, numpy }:
-
-buildPythonPackage rec {
-  pname = "pyjet";
-  version = "1.6.0";
-
-  # tests not included in pypi tarball
-  src = fetchFromGitHub {
-    owner = "scikit-hep";
-    repo = pname;
-    rev = version;
-    sha256 = "0b68jnbfk2rw9i1nnwsrbrbgkj7r0w1nw0i9f8fah1wmn78k9csv";
-  };
-
-  # fix for python37
-  # https://github.com/scikit-hep/pyjet/issues/8
-  nativeBuildInputs = [ cython ];
-  preBuild = ''
-    for f in pyjet/src/*.{pyx,pxd}; do
-      cython --cplus "$f"
-    done
-  '';
-
-  propagatedBuildInputs = [ numpy ];
-  checkInputs = [ pytest ];
-  checkPhase = ''
-    mv pyjet _pyjet
-    pytest tests/
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/scikit-hep/pyjet";
-    description = "The interface between FastJet and NumPy";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4d9c1ffc0d4a..b1ce815561ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6457,8 +6457,6 @@ in {
 
   pyiqvia = callPackage ../development/python-modules/pyiqvia { };
 
-  pyjet = callPackage ../development/python-modules/pyjet { };
-
   pyjks = callPackage ../development/python-modules/pyjks { };
 
   pyjson5 = callPackage ../development/python-modules/pyjson5 { };
