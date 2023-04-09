From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python310Packages.roombapy: 1.6.7 -> 1.6.8
Date: Sun, 09 Apr 2023 11:15:48 +0000
Message-ID: <225407.patch.bb2e919ee791@nixpkgs.nixlore.dev>
In-Reply-To: <225407@nixpkgs.nixlore.dev>
References: <225407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225407/commits/bb2e919ee791b08269215e256265dc2b0b4f00a3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pschmitt/roombapy/releases/tag/1.6.8
---
 .../python-modules/roombapy/default.nix       | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
index 9a7642318aa1..075bf6ba084c 100644
--- a/pkgs/development/python-modules/roombapy/default.nix
+++ b/pkgs/development/python-modules/roombapy/default.nix
@@ -2,6 +2,7 @@
 , amqtt
 , buildPythonPackage
 , fetchFromGitHub
+, orjson
 , paho-mqtt
 , poetry-core
 , pytest-asyncio
@@ -11,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "roombapy";
-  version = "1.6.7";
+  version = "1.6.8";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,14 +21,24 @@ buildPythonPackage rec {
     owner = "pschmitt";
     repo = "roombapy";
     rev = "refs/tags/${version}";
-    hash = "sha256-cZoHUup3Znna4Za5twYyua3r03InapzU4c1aRrG6rpo=";
+    hash = "sha256-z9D9FiE+14/x05AFu3EpBYlAqpDPc5y6S+pLTsSO0cU=";
   };
 
+  postPatch = ''
+    # hbmqtt was replaced by amqtt
+    substituteInPlace tests/test_roomba_integration.py \
+      --replace "from hbmqtt.broker import Broker" "from amqtt.broker import Broker"
+
+    substituteInPlace pyproject.toml \
+      --replace 'orjson = ">=3.8.7"' 'orjson = "*"'
+  '';
+
   nativeBuildInputs = [
     poetry-core
   ];
 
   propagatedBuildInputs = [
+    orjson
     paho-mqtt
   ];
 
@@ -37,12 +48,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    # hbmqtt was replaced by amqtt
-    substituteInPlace tests/test_roomba_integration.py \
-      --replace "from hbmqtt.broker import Broker" "from amqtt.broker import Broker"
-  '';
-
   disabledTestPaths = [
     # Requires network access
     "tests/test_discovery.py"
