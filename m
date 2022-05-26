From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyramid-jinja2: rename and diable failing tests
Date: Thu, 26 May 2022 15:00:49 +0000
Message-ID: <174750.patch.0829cadaabf2@nixpkgs.nixlore.dev>
In-Reply-To: <174750@nixpkgs.nixlore.dev>
References: <174750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174750/commits/0829cadaabf2d56981bfb1771fd5e1e9a2020143
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyramid_jinja2/default.nix | 28 +++++++++++++++++--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyramid_jinja2/default.nix b/pkgs/development/python-modules/pyramid_jinja2/default.nix
index 455f4fb73b6c..8a2e39ce1206 100644
--- a/pkgs/development/python-modules/pyramid_jinja2/default.nix
+++ b/pkgs/development/python-modules/pyramid_jinja2/default.nix
@@ -4,6 +4,7 @@
 , webtest
 , jinja2
 , pyramid
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -15,8 +16,31 @@ buildPythonPackage rec {
     sha256 = "sha256-8nEGnZ6ay6x622kSGQqEj2M49+V6+68+lSN/6DzI9NI=";
   };
 
-  buildInputs = [ webtest ];
-  propagatedBuildInputs = [ jinja2 pyramid ];
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "--cov" ""
+  '';
+
+  buildInputs = [
+    webtest
+  ];
+
+  propagatedBuildInputs = [
+    jinja2
+    pyramid
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # mismatch in the expected package path:
+    #   wants: pyramid_jinja2
+    #   gets:  pyramid_jinja2-2.10
+    "test_options"
+    "test_it_relative_to_package"
+  ];
 
   pythonImportsCheck = [ "pyramid_jinja2" ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 003f9a516f36..61817ca9efb6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -109,6 +109,7 @@ mapAliases ({
   pycallgraph = throw "pycallgraph has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
   pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
+  pyramid_jinja2 = pyramid-jinja2; # added 2022-05-26
   pyreadability = readability-lxml; # added 2022-05-24
   pysmart-smartx = pysmart; # added 2021-10-22
   pytest_6 = pytest; # added 2022-02-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fe618420d6f..1ddc2c28f5f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7811,7 +7811,7 @@ in {
 
   pyramid_hawkauth = callPackage ../development/python-modules/pyramid_hawkauth { };
 
-  pyramid_jinja2 = callPackage ../development/python-modules/pyramid_jinja2 { };
+  pyramid-jinja2 = callPackage ../development/python-modules/pyramid_jinja2 { };
 
   pyramid_mako = callPackage ../development/python-modules/pyramid_mako { };
 
