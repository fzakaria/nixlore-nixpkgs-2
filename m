From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.apple-weatherkit: 1.0.3 -> 1.0.4
Date: Sat, 16 Sep 2023 21:40:14 +0000
Message-ID: <255541.patch.79089bfafada@nixpkgs.nixlore.dev>
In-Reply-To: <255541@nixpkgs.nixlore.dev>
References: <255541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255541/commits/79089bfafada9fd30baa09b6315ec263eeb2e953
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tjhorner/python-weatherkit/compare/refs/tags/v1.0.3...v1.0.4

Changelog: https://github.com/tjhorner/python-weatherkit/releases/tag/v1.0.4
---
 .../python-modules/apple-weatherkit/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/apple-weatherkit/default.nix b/pkgs/development/python-modules/apple-weatherkit/default.nix
index 893ba81df44e..89363e859bd0 100644
--- a/pkgs/development/python-modules/apple-weatherkit/default.nix
+++ b/pkgs/development/python-modules/apple-weatherkit/default.nix
@@ -9,16 +9,16 @@
 
 buildPythonPackage rec {
   pname = "apple-weatherkit";
-  version = "1.0.3";
+  version = "1.0.4";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "tjhorner";
     repo = "python-weatherkit";
     rev = "refs/tags/v${version}";
-    hash = "sha256-nMszmE+I/MqXvwS0DazknRjRUP6WxVJ1mvteOam5pvE=";
+    hash = "sha256-G/0hyK2rjdSSnVnvAUGyDvsfNMHVgAD7NHfNFmdBCNA=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     pyjwt
-  ];
+  ] ++ pyjwt.optional-dependencies.crypto;
 
   # Module has no tests
   doCheck = false;
