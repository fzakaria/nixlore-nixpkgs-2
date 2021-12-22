From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.grpcio-status: 1.42.0 -> 1.43.0
Date: Wed, 22 Dec 2021 02:01:56 +0000
Message-ID: <151666.patch.aa8a57e57781@nixpkgs.nixlore.dev>
In-Reply-To: <151666@nixpkgs.nixlore.dev>
References: <151666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151666/commits/aa8a57e57781a4333f5785b71bc56ff49a5d6f6c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Don't inherit version from grpc
  - Avoid version, FOD mismatch
---
 pkgs/development/python-modules/grpcio-status/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-status/default.nix b/pkgs/development/python-modules/grpcio-status/default.nix
index cb36e4387ef3..b20426c0288f 100644
--- a/pkgs/development/python-modules/grpcio-status/default.nix
+++ b/pkgs/development/python-modules/grpcio-status/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , googleapis-common-protos
-, grpc
 , grpcio
 , protobuf
 , pythonOlder
@@ -10,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "grpcio-status";
-  inherit (grpc) version;
+  version = "1.43.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "JVM8TWXX1ROmOPDEuIsrZnAOO/Q+aZWlWjvRXsC3eQI=";
+    sha256 = "sha256-IXWQBvNqf/v/GH1BkfQRjActiqn6aCOhGq14QqPGzNA=";
   };
 
   propagatedBuildInputs = [
