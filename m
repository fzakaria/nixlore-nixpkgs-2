From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hash mismatch for grpcio-status-1.43.0.tar.gz
Date: Wed, 22 Dec 2021 00:41:56 +0000
Message-ID: <151647.c999192566@nixpkgs.nixlore.dev>
In-Reply-To: <151647@nixpkgs.nixlore.dev>
References: <151647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151647#issuecomment-999192566
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens because grpcio-status uses the version of grpc to fetch the package from pypi,
I think we can solve it using something like:

```diff
--- i/pkgs/development/python-modules/grpcio-status/default.nix
+++ w/pkgs/development/python-modules/grpcio-status/default.nix
@@ -10,15 +10,12 @@
 
 buildPythonPackage rec {
   pname = "grpcio-status";
-  inherit (grpc) version;
+  inherit (grpc) src version;
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "JVM8TWXX1ROmOPDEuIsrZnAOO/Q+aZWlWjvRXsC3eQI=";
-  };
+  sourceRoot = "source/src/python/grpcio_status";
 
   propagatedBuildInputs = [
     googleapis-common-protos
```
