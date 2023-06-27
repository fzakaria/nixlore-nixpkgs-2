From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.tago: 3.0.0 -> 3.1.1
Date: Tue, 27 Jun 2023 09:15:13 +0000
Message-ID: <240080.patch.67f7e1c8ef4a@nixpkgs.nixlore.dev>
In-Reply-To: <240080@nixpkgs.nixlore.dev>
References: <240080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240080/commits/67f7e1c8ef4a3774e7bcec156c0db9bee0d52e55
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tago-io/tago-sdk-python/compare/refs/tags/v3.0.0...v3.1.1

Changelog: https://github.com/tago-io/tago-sdk-python/releases/tag/v3.1.1
---
 pkgs/development/python-modules/tago/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tago/default.nix b/pkgs/development/python-modules/tago/default.nix
index 86923a219ea8..d20d99f9ebc1 100644
--- a/pkgs/development/python-modules/tago/default.nix
+++ b/pkgs/development/python-modules/tago/default.nix
@@ -5,13 +5,14 @@
 , promise
 , python-socketio
 , pythonOlder
+, pythonRelaxDepsHook
 , requests
 , websockets
 }:
 
 buildPythonPackage rec {
   pname = "tago";
-  version = "3.0.0";
+  version = "3.1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -19,10 +20,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tago-io";
     repo = "tago-sdk-python";
-    rev = version;
-    hash = "sha256-eu6n83qmo1PQKnR/ellto04xi/3egl+LSKMOG277X1k=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-q1xcPF+oeQsCAZjeYTVY2aaKFmb8rCTWVikGxdpPQ28=";
   };
 
+  pythonRelaxDeps = true;
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
     aiohttp
     promise
@@ -41,6 +48,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module for interacting with Tago.io";
     homepage = "https://github.com/tago-io/tago-sdk-python";
+    changelog = "https://github.com/tago-io/tago-sdk-python/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
