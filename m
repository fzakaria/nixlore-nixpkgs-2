From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.yolink-api: 0.1.5 -> 0.2.4
Date: Thu, 05 Jan 2023 21:12:43 +0000
Message-ID: <209222.patch.9677f00b282e@nixpkgs.nixlore.dev>
In-Reply-To: <209222@nixpkgs.nixlore.dev>
References: <209222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209222/commits/9677f00b282e11fa4263e3edeaefcbff857cce29
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/YoSmart-Inc/yolink-api/compare/refs/tags/v0.1.5...v0.2.4

Changelog: https://github.com/YoSmart-Inc/yolink-api/releases/tag/v0.2.4
---
 pkgs/development/python-modules/yolink-api/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yolink-api/default.nix b/pkgs/development/python-modules/yolink-api/default.nix
index e882a48c6332..8e8c4ea1ce9d 100644
--- a/pkgs/development/python-modules/yolink-api/default.nix
+++ b/pkgs/development/python-modules/yolink-api/default.nix
@@ -5,11 +5,12 @@
 , paho-mqtt
 , pydantic
 , pythonOlder
+, tenacity
 }:
 
 buildPythonPackage rec {
   pname = "yolink-api";
-  version = "0.1.5";
+  version = "0.2.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,13 +19,14 @@ buildPythonPackage rec {
     owner = "YoSmart-Inc";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-6Ch17aKUT8jVUo+pYD5EvydEzP/TTjLtgkUQJnHYkKg=";
+    hash = "sha256-zkZpP5X5D9BkR5ny43tJsjBRhF6XZ6Q2VvOiI+QUcfA=";
   };
 
   propagatedBuildInputs = [
     aiohttp
     paho-mqtt
     pydantic
+    tenacity
   ];
 
   # Module has no tests
