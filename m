From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pvlib: 0.7.2 -> 0.10.0
Date: Sun, 02 Jul 2023 23:26:38 +0000
Message-ID: <241190.patch.6c00f165ff7c@nixpkgs.nixlore.dev>
In-Reply-To: <241190@nixpkgs.nixlore.dev>
References: <241190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241190/commits/6c00f165ff7c2d3dee077f665405640e4d7e9262
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pvlib/default.nix          | 71 ++++++++++---------
 1 file changed, 37 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/pvlib/default.nix b/pkgs/development/python-modules/pvlib/default.nix
index dcdad33afa91..8f07f7bf0be6 100644
--- a/pkgs/development/python-modules/pvlib/default.nix
+++ b/pkgs/development/python-modules/pvlib/default.nix
@@ -1,48 +1,51 @@
-{ lib, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder, numpy, pandas, pytz, six
-, pytestCheckHook, flaky, mock, pytest-mock, requests }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, h5py
+, numpy
+, pandas
+, pytestCheckHook
+, pytest-mock
+, pytest-remotedata
+, pytest-rerunfailures
+, pytest-timeout
+, pytz
+, requests
+, requests-mock
+, scipy
+, setuptools
+}:
 
 buildPythonPackage rec {
   pname = "pvlib";
-  version = "0.7.2";
-
-  # Support for Python <3.5 dropped in 0.6.3 on June 1, 2019.
-  disabled = pythonOlder "3.5";
+  version = "0.10.0";
+  format = "pyproject";
 
   src = fetchPypi{
     inherit pname version;
-    sha256 = "40708492ed0a41e900d36933b9b9ab7b575c72ebf3eee81293c626e301aa7ea1";
+    hash = "sha256-K/f6tjBznXYJz+Y5tVS1Bj+DKcPtCPlwiKe/YTEsGSI=";
   };
 
-  patches = [
-    # enable later pandas versions, remove next bump
-    (fetchpatch {
-      url = "https://github.com/pvlib/pvlib-python/commit/010a2adc9e9ef6fe9f2aea4c02d7e6ede9f96a53.patch";
-      sha256 = "0jibn4khixz6hv6racmp86m5mcms0ysz1y5bgpplw1kcvf8sn04x";
-      excludes = [
-        "pvlib/tests/test_inverter.py"
-        "docs/sphinx/source/whatsnew/v0.8.0.rst"
-        "ci/requirements-py35-min.yml"
-      ];
-    })
+  nativeBuildInputs = [
+    setuptools
   ];
 
-  nativeCheckInputs = [ pytestCheckHook flaky mock pytest-mock ];
-  propagatedBuildInputs = [ numpy pandas pytz six requests ];
+  propagatedBuildInputs = [
+    h5py
+    numpy
+    pandas
+    pytz
+    requests
+    scipy
+  ];
 
-  # Skip a few tests that try to access some URLs
-  pytestFlagsArray = [ "pvlib/tests" ];
-  disabledTests = [
-    "read_srml_dt_index"
-    "read_srml_month_from_solardata"
-    "get_psm3"
-    "pvgis"
-    "read_surfrad_network"
-    "remote"
-    # small rounding errors, E.g <1e-10^5
-    "calcparams_pvsyst"
-    "martin_ruiz_diffuse"
-    "hsu"
-    "backtrack"
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+    pytest-remotedata
+    pytest-rerunfailures
+    pytest-timeout
+    requests-mock
   ];
 
   meta = with lib; {
