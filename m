From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.tempora: fix tests
Date: Mon, 22 Jun 2020 22:51:12 +0000
Message-ID: <91322.patch.1b3cfd0ec84f@nixpkgs.nixlore.dev>
In-Reply-To: <91322@nixpkgs.nixlore.dev>
References: <91322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91322/commits/1b3cfd0ec84fc1c8db1af6f33988db5255c01981
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tempora/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tempora/default.nix b/pkgs/development/python-modules/tempora/default.nix
index d1f40f349f4f..9b54953d28ce 100644
--- a/pkgs/development/python-modules/tempora/default.nix
+++ b/pkgs/development/python-modules/tempora/default.nix
@@ -1,5 +1,6 @@
 { lib, buildPythonPackage, fetchPypi
 , setuptools_scm, pytest, freezegun, backports_unittest-mock
+, pytest-black, pytestcov, pytest-flake8
 , six, pytz, jaraco_functools }:
 
 buildPythonPackage rec {
@@ -11,15 +12,15 @@ buildPythonPackage rec {
     sha256 = "e370d822cf48f5356aab0734ea45807250f5120e291c76712a1d766b49ae34f8";
   };
 
-  buildInputs = [ setuptools_scm ];
+  nativeBuildInputs = [ setuptools_scm ];
 
   propagatedBuildInputs = [ six pytz jaraco_functools ];
 
-  checkInputs = [ pytest freezegun backports_unittest-mock ];
+  checkInputs = [ pytest pytest-flake8 pytest-black pytestcov freezegun backports_unittest-mock ];
 
+  # missing pytest-freezegun package
   checkPhase = ''
-    substituteInPlace pytest.ini --replace "--flake8" ""
-    pytest
+    pytest -k 'not get_nearest_year_for_day'
   '';
 
   meta = with lib; {
