From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-binance: 0.7.9 -> 1.0.10
Date: Sat, 15 May 2021 07:56:01 +0000
Message-ID: <123073.patch.0c6717db1d97@nixpkgs.nixlore.dev>
In-Reply-To: <123073@nixpkgs.nixlore.dev>
References: <123073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123073/commits/0c6717db1d973c5d0d66bba05a20f37352ecca73
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-binance/default.nix | 29 +++++++++++++++----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-binance/default.nix b/pkgs/development/python-modules/python-binance/default.nix
index a750f02505ac..de881459043a 100644
--- a/pkgs/development/python-modules/python-binance/default.nix
+++ b/pkgs/development/python-modules/python-binance/default.nix
@@ -1,20 +1,37 @@
 { lib, buildPythonPackage, fetchPypi
 , pytest, requests-mock, tox
-, autobahn, certifi, chardet, cryptography, dateparser, pyopenssl, requests, service-identity, twisted, ujson }:
+, aiohttp
+, dateparser
+, requests
+, six
+, ujson
+, websockets
+}:
 
 buildPythonPackage rec {
-  version = "0.7.9";
+  version = "1.0.10";
   pname = "python-binance";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "476459d91f6cfe0a37ccac38911643ea6cca632499ad8682e0957a075f73d239";
+    sha256 = "sha256-5U/xMJ0iPij3Y+6SKuKQHspSiktxJVrDQzHPoJCM4H8=";
   };
 
-  doCheck = false;  # Tries to test multiple interpreters with tox
-  checkInputs = [ pytest requests-mock tox ];
+  propagatedBuildInputs = [ 
+    aiohttp
+    dateparser
+    requests
+    six
+    ujson
+    websockets
+  ];
+
+  checkInputs = [
+    pytest
+    requests-mock
+  ];
 
-  propagatedBuildInputs = [ autobahn certifi chardet cryptography dateparser pyopenssl requests service-identity twisted ujson ];
+  doCheck = false;  # Tries to test multiple interpreters with tox
 
   meta = {
     description = "Binance Exchange API python implementation for automated trading";
