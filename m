From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.jupyter-client: normalize pname
Date: Fri, 18 Aug 2023 15:23:26 +0000
Message-ID: <249978.patch.dd2f9a8d2791@nixpkgs.nixlore.dev>
In-Reply-To: <249978@nixpkgs.nixlore.dev>
References: <249978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249978/commits/dd2f9a8d27919690b2c224fb1fd6424a11a8e0a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-client/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-client/default.nix b/pkgs/development/python-modules/jupyter-client/default.nix
index 5bc9f40c82c1..d4f9977011fa 100644
--- a/pkgs/development/python-modules/jupyter-client/default.nix
+++ b/pkgs/development/python-modules/jupyter-client/default.nix
@@ -14,12 +14,13 @@
 }:
 
 buildPythonPackage rec {
-  pname = "jupyter_client";
+  pname = "jupyter-client";
   version = "8.3.0";
   format = "pyproject";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "jupyter_client";
+    inherit version;
     hash = "sha256-OvaZIf6ZYXvhZwOZoLhXrWcnXu/PopHiyBoWC3tlD18=";
   };
 
