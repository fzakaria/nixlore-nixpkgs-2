From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2Packages.aioconsole: disable
Date: Fri, 16 Oct 2020 11:31:07 +0000
Message-ID: <100714.patch.6bbc7f67f220@nixpkgs.nixlore.dev>
In-Reply-To: <100714@nixpkgs.nixlore.dev>
References: <100714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100714/commits/6bbc7f67f220dfe77c4dca81d1e0ebc81fa5df92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  Processing ./aioconsole-0.3.0-py2-none-any.whl
  ERROR: Package 'aioconsole' requires a different Python: 2.7.18 not in '>=3.6'
```
---
 pkgs/development/python-modules/aioconsole/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioconsole/default.nix b/pkgs/development/python-modules/aioconsole/default.nix
index ca16b7d7feaf..3090c3cb1f6e 100644
--- a/pkgs/development/python-modules/aioconsole/default.nix
+++ b/pkgs/development/python-modules/aioconsole/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi, pythonOlder }:
 
 # This package provides a binary "apython" which sometimes invokes
 # [sys.executable, '-m', 'aioconsole'] as a subprocess. If apython is
@@ -11,6 +11,7 @@
 buildPythonPackage rec {
   pname = "aioconsole";
   version = "0.3.0";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
