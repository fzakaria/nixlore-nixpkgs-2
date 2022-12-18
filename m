From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.appthreat-vulnerability-db: 4.1.12 -> 4.2.0
Date: Sun, 18 Dec 2022 09:31:29 +0000
Message-ID: <206681.patch.38b97cdda5de@nixpkgs.nixlore.dev>
In-Reply-To: <206681@nixpkgs.nixlore.dev>
References: <206681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206681/commits/38b97cdda5de4439d3361571142e833cc7ede5f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AppThreat/vulnerability-db/compare/refs/tags/v4.1.12...v4.2.0

Changelog: https://github.com/AppThreat/vulnerability-db/releases/tag/v4.2.0
---
 .../python-modules/appthreat-vulnerability-db/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index b57e9d4f60c0..5f5a24600dec 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -3,19 +3,19 @@
 , buildPythonPackage
 , cvss
 , fetchFromGitHub
+, httpx
 , msgpack
 , orjson
 , packageurl-python
 , pytestCheckHook
 , pythonOlder
-, requests
 , semver
 , tabulate
 }:
 
 buildPythonPackage rec {
   pname = "appthreat-vulnerability-db";
-  version = "4.1.12";
+  version = "4.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -24,16 +24,16 @@ buildPythonPackage rec {
     owner = "AppThreat";
     repo = "vulnerability-db";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DHjB8hT9rP1yyeo9I5D8JGIXq+17RYX+e6H7BBuWTw4=";
+    hash = "sha256-uZkPQYuF8EbX5+Qyj7CjxJhpT+DywCSwbORKXqaY0z8=";
   };
 
   propagatedBuildInputs = [
     appdirs
     cvss
+    httpx
     msgpack
     orjson
     packageurl-python
-    requests
     semver
     tabulate
   ];
