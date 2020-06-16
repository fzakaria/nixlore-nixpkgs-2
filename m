From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] pythonPackages.astral: disable for python2
Date: Tue, 16 Jun 2020 20:05:19 +0000
Message-ID: <90636.patch.d5ca07e16024@nixpkgs.nixlore.dev>
In-Reply-To: <90636@nixpkgs.nixlore.dev>
References: <90636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90636/commits/d5ca07e16024b2696caa1e08019de670bd3307a9
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  Processing ./astral-2.2-py2-none-any.whl
  ERROR: Package 'astral' requires a different Python: 2.7.18 not in '>=3.6'
```
---
 pkgs/development/python-modules/astral/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/astral/default.nix b/pkgs/development/python-modules/astral/default.nix
index 11a29f5d37a9..13c9932a1283 100644
--- a/pkgs/development/python-modules/astral/default.nix
+++ b/pkgs/development/python-modules/astral/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, buildPythonPackage, fetchPypi, pytz, requests, pytest }:
+{ stdenv, buildPythonPackage, fetchPypi, isPy27, pytz, requests, pytest }:
 
 buildPythonPackage rec {
   pname = "astral";
   version = "2.2";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
