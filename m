From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.httpcore: 0.16.3 -> 0.17.0, add passthru.tests
Date: Sun, 19 Mar 2023 21:31:31 +0000
Message-ID: <222088.patch.f5e32567cefc@nixpkgs.nixlore.dev>
In-Reply-To: <222088@nixpkgs.nixlore.dev>
References: <222088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222088/commits/f5e32567cefc09893ccc10853ce0845caaf79108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/encode/httpcore/compare/refs/tags/0.16.3...0.17.0
---
 pkgs/development/python-modules/httpcore/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore/default.nix b/pkgs/development/python-modules/httpcore/default.nix
index 171acd803c55..3c7131122af2 100644
--- a/pkgs/development/python-modules/httpcore/default.nix
+++ b/pkgs/development/python-modules/httpcore/default.nix
@@ -13,11 +13,14 @@
 , pythonOlder
 , sniffio
 , socksio
+# for passthru.tests
+, httpx
+, httpx-socks
 }:
 
 buildPythonPackage rec {
   pname = "httpcore";
-  version = "0.16.3";
+  version = "0.17.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -26,7 +29,7 @@ buildPythonPackage rec {
     owner = "encode";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-3bC97CTZi6An+owjoJF7Irtr7ONbP8RtNdTIGJRy0Ng=";
+    hash = "sha256-DGGCCdnfe9gpW2EC9iDLZmZmowRDTKICaTIU+7ThwmE=";
   };
 
   propagatedBuildInputs = [
@@ -68,6 +71,10 @@ buildPythonPackage rec {
     "--asyncio-mode=strict"
   ];
 
+  passthru.tests = {
+    inherit httpx httpx-socks;
+  };
+
   meta = with lib; {
     description = "A minimal low-level HTTP client";
     homepage = "https://github.com/encode/httpcore";
