From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.aiocache: add optional-dependencies
Date: Fri, 10 Feb 2023 22:08:56 +0000
Message-ID: <215739.patch.caf3e38874e3@nixpkgs.nixlore.dev>
In-Reply-To: <215739@nixpkgs.nixlore.dev>
References: <215739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215739/commits/caf3e38874e328c43d7eac59f51a09795c7b932e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiocache/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index b96d97ee409a..cca2c68c52fa 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -20,10 +20,14 @@ buildPythonPackage rec {
     hash = "sha256-jNfU5jT2xLgwVeVp8jXrQ6QQuUDwMOxf+hZ7VFsMFpM=";
   };
 
-  propagatedBuildInputs = [
-    aioredis
-    msgpack
-  ];
+  passthru.optional-dependencies = {
+    redis = [
+      redis
+    ];
+    msgpack = [
+      msgpack
+    ];
+  };
 
   # aiomcache would be required but last release was in 2017
   doCheck = false;
