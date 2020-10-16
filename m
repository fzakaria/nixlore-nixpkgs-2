From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2Packages.numcodes: disable for python2
Date: Fri, 16 Oct 2020 06:51:13 +0000
Message-ID: <100690.patch.747210c854b3@nixpkgs.nixlore.dev>
In-Reply-To: <100690@nixpkgs.nixlore.dev>
References: <100690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100690/commits/747210c854b3a59027ceabeb3f696092cf521135
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setup.py no longer compatible with python2
```
    File "setup.py", line 48
      print('[numcodecs]', *msg, **kwargs)
                           ^
  SyntaxError: invalid syntax
```
---
 pkgs/development/python-modules/numcodecs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index a28a951b32f1..3857e80bbd39 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , setuptools_scm
 , cython
 , numpy
@@ -13,6 +14,7 @@
 buildPythonPackage rec {
   pname = "numcodecs";
   version = "0.7.2";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
