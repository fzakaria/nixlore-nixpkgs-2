From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.backports_unittest-mock: remove
Date: Fri, 28 Jul 2023 15:26:45 +0000
Message-ID: <245894.patch.0e1093ec3122@nixpkgs.nixlore.dev>
In-Reply-To: <245894@nixpkgs.nixlore.dev>
References: <245894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245894/commits/0e1093ec31221740831cd46dc716bffdd3b011a5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we no longer need to backport to python3.2
---
 .../backports_unittest-mock/default.nix       | 26 -------------------
 .../python-modules/sseclient/default.nix      |  2 --
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/backports_unittest-mock/default.nix

diff --git a/pkgs/development/python-modules/backports_unittest-mock/default.nix b/pkgs/development/python-modules/backports_unittest-mock/default.nix
deleted file mode 100644
index 99980cba6bff..000000000000
--- a/pkgs/development/python-modules/backports_unittest-mock/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, setuptools-scm, mock }:
-
-buildPythonPackage rec {
-  pname = "backports.unittest_mock";
-  version = "1.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "eff58e53de8fdeb27a1c87a9d57e7b91d15d1bc3854e85344b1a2e69f31ecda7";
-  };
-
-  propagatedBuildInputs = [ mock ];
-
-  buildInputs = [ setuptools-scm ];
-
-  # does not contain tests
-  doCheck = false;
-  pythonImportsCheck = [ "backports.unittest_mock" ];
-
-  meta = with lib; {
-    description = "Provides a function install() which makes the mock module";
-    homepage = "https://github.com/jaraco/backports.unittest_mock";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/sseclient/default.nix b/pkgs/development/python-modules/sseclient/default.nix
index b0a3fac3f328..bc1be1222bbe 100644
--- a/pkgs/development/python-modules/sseclient/default.nix
+++ b/pkgs/development/python-modules/sseclient/default.nix
@@ -1,5 +1,4 @@
 { lib
-, backports_unittest-mock
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
@@ -26,7 +25,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    backports_unittest-mock
     pytestCheckHook
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7736baef2237..bc61bdca3f3d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -51,6 +51,7 @@ mapAliases ({
   backports_csv = throw "backports_csv has been removed, since we no longer need to backport to python2"; # added 2023-07-28
   backports_functools_lru_cache = throw "backports_functools_lru_cache has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
   backports_tempfile = throw "backports_tempfile has been removed, since we no longer need to backport to python3.3"; # added 2023-07-28
+  backports_unittest-mock = throw "backports_unittest-mock has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
   bedup = throw "bedup was removed because it was broken and abandoned upstream"; # added 2023-02-04
   bitcoin-price-api = throw "bitcoin-price-api has been removed, it was using setuptools 2to3 translation feautre, which has been removed in setuptools 58"; # added 2022-02-15
   BlinkStick = blinkstick; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d58d2b62f42e..0c7021a45ef1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1207,8 +1207,6 @@ self: super: with self; {
 
   backports-shutil-which = callPackage ../development/python-modules/backports-shutil-which { };
 
-  backports_unittest-mock = callPackage ../development/python-modules/backports_unittest-mock { };
-
   backports_weakref = callPackage ../development/python-modules/backports_weakref { };
 
   backports-zoneinfo = callPackage ../development/python-modules/backports-zoneinfo { };
