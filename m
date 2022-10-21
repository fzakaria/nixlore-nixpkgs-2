From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.channels-redis: 3.4.1 -> 4.0.0
Date: Fri, 21 Oct 2022 08:58:55 +0000
Message-ID: <197042.patch.a169e6f7b268@nixpkgs.nixlore.dev>
In-Reply-To: <197042@nixpkgs.nixlore.dev>
References: <197042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197042/commits/a169e6f7b268e87d817400f7cf52243e525a5b47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/channels-redis/default.nix | 48 ++++++++++++-------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/channels-redis/default.nix b/pkgs/development/python-modules/channels-redis/default.nix
index 6ee3dc340c63..9d24655c36f4 100644
--- a/pkgs/development/python-modules/channels-redis/default.nix
+++ b/pkgs/development/python-modules/channels-redis/default.nix
@@ -3,7 +3,8 @@
 , asgiref
 , buildPythonPackage
 , channels
-, fetchPypi
+, cryptography
+, fetchFromGitHub
 , hiredis
 , msgpack
 , pythonOlder
@@ -12,34 +13,47 @@
 
 buildPythonPackage rec {
   pname = "channels-redis";
-  version = "3.4.1";
+  version = "4.0.0";
+  format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit version;
-    pname = "channels_redis";
-    sha256 = "sha256-eOSi8rKnRP5ah4SOw2te5J9SLGgIzv5sWDZj0NUx+qg=";
+  src = fetchFromGitHub {
+    owner = "django";
+    repo = "channels_redis";
+    rev = version;
+    hash = "sha256-YiLNrMRroa8T4uPNwa5ussFoFYjyg31waGpBGhAETmY=";
   };
 
-  buildInputs = [ redis hiredis ];
-
-  propagatedBuildInputs = [ channels msgpack aioredis asgiref ];
+  buildInputs = [
+    hiredis
+    redis
+  ];
+
+  propagatedBuildInputs = [
+    aioredis
+    asgiref
+    channels
+    msgpack
+  ];
+
+  passthru.optional-dependencies = {
+    cryptography = [
+      cryptography
+    ];
+  };
 
   # Fails with : ConnectionRefusedError: [Errno 111] Connect call failed ('127.0.0.1', 6379)
   # (even with a local Redis instance running)
   doCheck = false;
 
-  postPatch = ''
-    sed -i "s/msgpack~=0.6.0/msgpack/" setup.py
-    sed -i "s/aioredis~=1.0/aioredis/" setup.py
-  '';
-
-  pythonImportsCheck = [ "channels_redis" ];
+  pythonImportsCheck = [
+    "channels_redis"
+  ];
 
   meta = with lib; {
-    homepage = "https://github.com/django/channels_redis/";
     description = "Redis-backed ASGI channel layer implementation";
+    homepage = "https://github.com/django/channels_redis/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ mmai ];
   };
