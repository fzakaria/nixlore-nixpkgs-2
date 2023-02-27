From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.suseapi: remove
Date: Mon, 27 Feb 2023 13:57:09 +0000
Message-ID: <218616.patch.36e654185065@nixpkgs.nixlore.dev>
In-Reply-To: <218616@nixpkgs.nixlore.dev>
References: <218616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218616/commits/36e654185065cc26117ffac4ec3031a43c7533c7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- is no longer maintained
- requires suds-jurko which is also no longer maintained
---
 .../python-modules/suseapi/default.nix        | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/suseapi/default.nix

diff --git a/pkgs/development/python-modules/suseapi/default.nix b/pkgs/development/python-modules/suseapi/default.nix
deleted file mode 100644
index 83925dd64d93..000000000000
--- a/pkgs/development/python-modules/suseapi/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, django
-, suds-jurko
-, python-ldap
-, mechanize
-, beautifulsoup4
-, pyxdg
-, python-dateutil
-, requests
-, httpretty
-}:
-
-buildPythonPackage rec {
-  pname = "suseapi";
-  version = "0.24-31-g0fcbe96";
-
-  src = fetchFromGitHub {
-    owner = "openSUSE";
-    repo = "python-${pname}";
-    rev = version;
-    sha256 = "0hyzq0h1w8gp0zfvhqh7qsgcg1wp05a14371m6bn5a7gss93rbv4";
-  };
-
-  propagatedBuildInputs = [
-    django suds-jurko python-ldap mechanize beautifulsoup4 pyxdg python-dateutil requests
-  ];
-
-  buildInputs = [ httpretty ];
-
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/openSUSE/python-suseapi/";
-    description = "Python module to work with various SUSE services";
-    license = lib.licenses.gpl3Plus;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f78390ce9a52..045ca9b02f73 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -234,6 +234,7 @@ mapAliases ({
   sqlalchemy_migrate = sqlalchemy-migrate; # added 2021-10-28
   SQLAlchemy-ImageAttach = throw "sqlalchemy-imageattach has been removed as it is incompatible with sqlalchemy 1.4 and unmaintained"; # added 2022-04-23
   suds-jurko = throw "suds-jurko has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2023-02-27
+  suseapi = throw "suseapi has been removed because it is no longer maintained"; # added 2023-02-27
   tensorflow-bin_2 = tensorflow-bin; # added 2021-11-25
   tensorflow-build_2 = tensorflow-build; # added 2021-11-25
   tensorflow-estimator = tensorflow-estimator-bin; # added 2023-01-17
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b975adf84dc1..63c7fc310b25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11226,8 +11226,6 @@ self: super: with self; {
 
   survey = callPackage ../development/python-modules/survey { };
 
-  suseapi = callPackage ../development/python-modules/suseapi { };
-
   svg2tikz = callPackage ../development/python-modules/svg2tikz { };
 
   svglib = callPackage ../development/python-modules/svglib { };
