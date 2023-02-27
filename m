From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.suds-jurko: remove
Date: Mon, 27 Feb 2023 13:21:58 +0000
Message-ID: <218612.patch.d63e95274a15@nixpkgs.nixlore.dev>
In-Reply-To: <218612@nixpkgs.nixlore.dev>
References: <218612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218612/commits/d63e95274a156b1cfabd220b9f1557f72e213628
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- still uses use_2to3
- unmaintained for a while
---
 .../python-modules/suds-jurko/default.nix     | 33 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/suds-jurko/default.nix

diff --git a/pkgs/development/python-modules/suds-jurko/default.nix b/pkgs/development/python-modules/suds-jurko/default.nix
deleted file mode 100644
index f2776265b067..000000000000
--- a/pkgs/development/python-modules/suds-jurko/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, isPyPy
-}:
-
-buildPythonPackage rec {
-  pname = "suds-jurko";
-  version = "0.6";
-  disabled = isPyPy;  # lots of failures
-
-  src = fetchPypi {
-    inherit pname version;
-    extension = "zip";
-    sha256 = "1s4radwf38kdh3jrn5acbidqlr66sx786fkwi0rgq61hn4n2bdqw";
-  };
-
-  doCheck = false;
-
-  postPatch = ''
-    # fails
-    substituteInPlace tests/test_transport_http.py \
-      --replace "test_sending_unicode_data" "noop"
-  '';
-
-  meta = with lib; {
-    description = "Lightweight SOAP client (Jurko's fork)";
-    homepage = "https://bitbucket.org/jurko/suds";
-    license = licenses.lgpl3;
-    broken = true; # Uses use2to3, which has been removed in setuptools>=58
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ce9c2b3916ed..619861bc96ed 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -233,6 +233,7 @@ mapAliases ({
   sphinxcontrib_plantuml = sphinxcontrib-plantuml; # added 2021-08-02
   sqlalchemy_migrate = sqlalchemy-migrate; # added 2021-10-28
   SQLAlchemy-ImageAttach = throw "sqlalchemy-imageattach has been removed as it is incompatible with sqlalchemy 1.4 and unmaintained"; # added 2022-04-23
+  suds-jurko = throw "suds-jurko has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2023-02-27
   tensorflow-bin_2 = tensorflow-bin; # added 2021-11-25
   tensorflow-build_2 = tensorflow-build; # added 2021-11-25
   tensorflow-estimator = tensorflow-estimator-bin; # added 2023-01-17
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08f7417ac863..28ef3f5ffdcb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11194,8 +11194,6 @@ self: super: with self; {
 
   subzerod = callPackage ../development/python-modules/subzerod { };
 
-  suds-jurko = callPackage ../development/python-modules/suds-jurko { };
-
   sumo = callPackage ../development/python-modules/sumo { };
 
   sumtypes = callPackage ../development/python-modules/sumtypes { };
