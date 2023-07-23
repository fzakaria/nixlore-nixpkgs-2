From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mypy: 1.3.0 -> 1.4.1
Date: Sun, 23 Jul 2023 00:51:27 +0000
Message-ID: <244567.c1646712858@nixpkgs.nixlore.dev>
In-Reply-To: <244567@nixpkgs.nixlore.dev>
References: <244567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244567#issuecomment-1646712858
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, for reasons I don't quite understand, the following diff does not afford [the required `hatchling` for tests](https://github.com/python/mypy/blob/master/test-data/packages/typedpkg_ns_a/pyproject.toml#L10), which is causing the above 17 test failures.

diff
```diff
diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index a566d4b5a7f..384e7cf036d 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -22,6 +22,7 @@
 # tests
 , attrs
 , filelock
+, hatchling
 , pytest-xdist
 , pytest-forked
 , pytestCheckHook
@@ -90,9 +91,10 @@ buildPythonPackage rec {
     "mypy.report"
   ];insights
 
-  checkInputs = [
+  nativeCheckInputs = [
     attrs
     filelock
+    hatchling
     pytest-xdist
     pytest-forked
     pytestCheckHook
```
