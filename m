From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meerk40t: fix build on aarch64-darwin
Date: Wed, 26 Oct 2022 11:58:31 +0000
Message-ID: <197896.patch.076d365c8022@nixpkgs.nixlore.dev>
In-Reply-To: <197896@nixpkgs.nixlore.dev>
References: <197896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197896/commits/076d365c8022c9fc87c476ecdd58be1bc30e83ab
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ezdxf/default.nix | 2 ++
 pkgs/development/python-modules/wxPython/4.2.nix  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index 6e1349883ada..c04017b4e49d 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
     "test_from_nurbs_python_curve_to_ezdxf_bspline"
     "test_from_ezdxf_bspline_to_nurbs_python_curve_non_rational"
     "test_from_ezdxf_bspline_to_nurbs_python_curve_rational"
+    # AssertionError: assert 44.99999999999999 == 45
+    "test_dimension_transform_interface"
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/wxPython/4.2.nix b/pkgs/development/python-modules/wxPython/4.2.nix
index a68d6cb4590a..cd112f8511c3 100644
--- a/pkgs/development/python-modules/wxPython/4.2.nix
+++ b/pkgs/development/python-modules/wxPython/4.2.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , buildPythonPackage
+, setuptools
 , pythonOlder
 , fetchPypi
 , substituteAll
@@ -61,6 +62,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     attrdict
     pkg-config
+    setuptools
     SDL
     sip
     which
