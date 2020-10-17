From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2Packages.bugsnag: disable python2
Date: Sat, 17 Oct 2020 01:52:25 +0000
Message-ID: <100786.patch.1f2f46b85a1f@nixpkgs.nixlore.dev>
In-Reply-To: <100786@nixpkgs.nixlore.dev>
References: <100786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100786/commits/1f2f46b85a1fa08ec5285bb23682e4e0a50f7e18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  Processing ./bugsnag-4.0.1-py2-none-any.whl
  ERROR: Package 'bugsnag' requires a different Python: 2.7.18 not in '>=3.5.*, <4'
```
---
 pkgs/development/python-modules/bugsnag/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bugsnag/default.nix b/pkgs/development/python-modules/bugsnag/default.nix
index dde9c8c4c1e3..a2c41599b360 100644
--- a/pkgs/development/python-modules/bugsnag/default.nix
+++ b/pkgs/development/python-modules/bugsnag/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , six
 , webob
 }:
@@ -8,6 +9,7 @@
 buildPythonPackage rec {
   pname = "bugsnag";
   version = "4.0.1";
+  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
