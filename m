From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.dictpath: remove
Date: Sat, 28 Jan 2023 11:54:47 +0000
Message-ID: <213143.patch.e5bac261727f@nixpkgs.nixlore.dev>
In-Reply-To: <213143@nixpkgs.nixlore.dev>
References: <213143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213143/commits/e5bac261727fd679126661d3bbf1809e6f5a6552
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dictpath/default.nix       | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dictpath/default.nix

diff --git a/pkgs/development/python-modules/dictpath/default.nix b/pkgs/development/python-modules/dictpath/default.nix
deleted file mode 100644
index 8fbe1661ecda..000000000000
--- a/pkgs/development/python-modules/dictpath/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, pytestCheckHook
-, six
-}:
-
-buildPythonPackage rec {
-  pname = "dictpath";
-  version = "0.4.3";
-
-  src = fetchFromGitHub {
-    owner = "p1c2u";
-    repo = "dictpath";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-4QRFjbeaggoEPVGAmSY+qVMNW0DKqarNfRXaH6B58ew=";
-  };
-
-  postPatch = ''
-    sed -i "/^addopts/d" setup.cfg
-  '';
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    six
-  ];
-
-  pythonImportsCheck = [ "dictpath" ];
-
-  meta = with lib; {
-    description = "Object-oriented dictionary paths";
-    homepage = "https://github.com/p1c2u/dictpath";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5430ab54c662..6c4511fa71bd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -55,6 +55,7 @@ mapAliases ({
   demjson = throw "demjson has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   detox = throw "detox is no longer maintained, and was broken since may 2019"; # added 2020-07-04
   dftfit = throw "dftfit dependency lammps-cython no longer builds"; # added 2021-07-04
+  dictpath = pathable; # added 2023-01-28
   diff_cover = diff-cover; # added 2021-07-02
   discogs_client = discogs-client; # added 2021-07-02
   djangorestframework-jwt = drf-jwt; # added 2021-07-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dac63cf3b790..650c5d3f04dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2389,8 +2389,6 @@ self: super: with self; {
 
   dictionaries = callPackage ../development/python-modules/dictionaries { };
 
-  dictpath = callPackage ../development/python-modules/dictpath { };
-
   dicttoxml = callPackage ../development/python-modules/dicttoxml { };
 
   dicttoxml2 = callPackage ../development/python-modules/dicttoxml2 { };
