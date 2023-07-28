From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.backports_tempfile: remove
Date: Fri, 28 Jul 2023 15:26:44 +0000
Message-ID: <245894.patch.1b8e164a0693@nixpkgs.nixlore.dev>
In-Reply-To: <245894@nixpkgs.nixlore.dev>
References: <245894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245894/commits/1b8e164a0693ecf4963cdfd4c8f2f362aca0ecd3
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we no longer need to backport to python3.3
---
 .../backports_tempfile/default.nix            | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/backports_tempfile/default.nix

diff --git a/pkgs/development/python-modules/backports_tempfile/default.nix b/pkgs/development/python-modules/backports_tempfile/default.nix
deleted file mode 100644
index 0e0f3ac03378..000000000000
--- a/pkgs/development/python-modules/backports_tempfile/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, unittestCheckHook
-, buildPythonPackage
-, fetchPypi
-, setuptools-scm
-, backports_weakref
-}:
-
-buildPythonPackage rec {
-  pname = "backports.tempfile";
-  version = "1.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1c648c452e8770d759bdc5a5e2431209be70d25484e1be24876cf2168722c762";
-  };
-
-  buildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ backports_weakref ];
-
-  # requires https://pypi.org/project/backports.test.support
-  doCheck = false;
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  unittestFlagsArray = [ "-s" "tests" ];
-
-  meta = {
-    description = "Backport of new features in Python's tempfile module";
-    license = lib.licenses.psfl;
-    homepage = "https://github.com/pjdelport/backports.tempfile";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 435557f2d176..7736baef2237 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -50,6 +50,7 @@ mapAliases ({
   Babel = babel; # added 2022-05-06
   backports_csv = throw "backports_csv has been removed, since we no longer need to backport to python2"; # added 2023-07-28
   backports_functools_lru_cache = throw "backports_functools_lru_cache has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
+  backports_tempfile = throw "backports_tempfile has been removed, since we no longer need to backport to python3.3"; # added 2023-07-28
   bedup = throw "bedup was removed because it was broken and abandoned upstream"; # added 2023-02-04
   bitcoin-price-api = throw "bitcoin-price-api has been removed, it was using setuptools 2to3 translation feautre, which has been removed in setuptools 58"; # added 2022-02-15
   BlinkStick = blinkstick; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5da873383e09..d58d2b62f42e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1207,8 +1207,6 @@ self: super: with self; {
 
   backports-shutil-which = callPackage ../development/python-modules/backports-shutil-which { };
 
-  backports_tempfile = callPackage ../development/python-modules/backports_tempfile { };
-
   backports_unittest-mock = callPackage ../development/python-modules/backports_unittest-mock { };
 
   backports_weakref = callPackage ../development/python-modules/backports_weakref { };
