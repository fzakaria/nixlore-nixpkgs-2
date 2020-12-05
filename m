From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pythonPackages.pyjade: remove
Date: Sat, 05 Dec 2020 00:48:53 +0000
Message-ID: <105935.patch.920f970a5a77@nixpkgs.nixlore.dev>
In-Reply-To: <105935@nixpkgs.nixlore.dev>
References: <105935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105935/commits/920f970a5a77f3f54aa595c5247c7d4ee0f196f0
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyjade is superseded by pypugjs and was only used by buildbot
---
 .../python-modules/pyjade/default.nix         | 29 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyjade/default.nix

diff --git a/pkgs/development/python-modules/pyjade/default.nix b/pkgs/development/python-modules/pyjade/default.nix
deleted file mode 100644
index ad6742f5deb3..000000000000
--- a/pkgs/development/python-modules/pyjade/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi, pyramid_mako, nose, django, jinja2
-, tornado, pyramid, Mako, six }:
-
-buildPythonPackage rec {
-  pname = "pyjade";
-  version = "4.0.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1mycn5cc9cp4fb0i2vzgkkk6d0glnkbilggwb4i99i09vr0vg5cd";
-  };
-
-  buildInputs = [ pyramid_mako nose django jinja2 tornado pyramid Mako ];
-  propagatedBuildInputs = [ six ];
-  postPatch = ''
-    sed -i 's/1.4.99/1.99/' setup.py
-  '';
-  checkPhase = ''
-    nosetests pyjade
-  '';
-  # No tests distributed. https://github.com/syrusakbary/pyjade/issues/262
-  doCheck = false;
-  meta = with stdenv.lib; {
-    description = "Jade syntax template adapter for Django, Jinja2, Mako and Tornado templates";
-    homepage    = "https://github.com/syrusakbary/pyjade";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ nand0p ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15607615d160..ebba1c1803d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5181,8 +5181,6 @@ in {
 
   pyipp = callPackage ../development/python-modules/pyipp { };
 
-  pyjade = callPackage ../development/python-modules/pyjade { };
-
   pyjet = callPackage ../development/python-modules/pyjet { };
 
   pyjks = callPackage ../development/python-modules/pyjks { };
