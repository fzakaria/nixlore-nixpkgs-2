From: =?utf-8?q?Danie=CC=88l_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-rerunfailures: add setuptools to propagatedBuildInputs
Date: Sat, 04 Feb 2023 13:16:59 +0000
Message-ID: <214548.patch.4b2ec865f510@nixpkgs.nixlore.dev>
In-Reply-To: <214548@nixpkgs.nixlore.dev>
References: <214548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214548/commits/4b2ec865f510501266fbd6c75f7755cb944a6398
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without setuptools in the environment, using this package fails with:

```
File "/nix/store/l84yz1qsb2yavdpibrfgnrlxnpd5i5s6-python3.10-pytest-rerunfailures-10.2/lib/python3.10/site-packages/pytest_rerunfailures.py", line 16, in <module>
from pkg_resources import DistributionNotFound
> ModuleNotFoundError: No module named 'pkg_resources'
```
---
 .../python-modules/pytest-rerunfailures/default.nix           | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-rerunfailures/default.nix b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
index a0e9bb1fb2a6..3197ea2261cb 100644
--- a/pkgs/development/python-modules/pytest-rerunfailures/default.nix
+++ b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, pythonOlder, fetchPypi, pytest, mock }:
+{ lib, buildPythonPackage, pythonOlder, fetchPypi, pytest, mock, setuptools }:
 
 buildPythonPackage rec {
   pname = "pytest-rerunfailures";
@@ -19,6 +19,8 @@ buildPythonPackage rec {
     py.test test_pytest_rerunfailures.py
   '';
 
+  propagatedBuildInputs = [ setuptools ];
+
   meta = with lib; {
     description = "Pytest plugin to re-run tests to eliminate flaky failures";
     homepage = "https://github.com/pytest-dev/pytest-rerunfailures";
