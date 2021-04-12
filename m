From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.python-smarttub: pin pyjwt at 1.7.1
Date: Mon, 12 Apr 2021 18:28:49 +0000
Message-ID: <119253.patch.4e9c5151b993@nixpkgs.nixlore.dev>
In-Reply-To: <119253@nixpkgs.nixlore.dev>
References: <119253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119253/commits/4e9c5151b9932d6b6035e9a0e5b9bad637531f35
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not yet support pyjwt>=2.0 and this package is only used
in the home-assistant context, which also pins 1.7.1.

https://github.com/mdz/python-smarttub/issues/10
---
 .../python-modules/python-smarttub/default.nix      | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
index 3e5889b93560..ec71448fe1d7 100644
--- a/pkgs/development/python-modules/python-smarttub/default.nix
+++ b/pkgs/development/python-modules/python-smarttub/default.nix
@@ -11,6 +11,17 @@
 , pythonOlder
 }:
 
+let
+  # https://github.com/mdz/python-smarttub/issues/10
+  pyjwt' = pyjwt.overridePythonAttrs (oldAttrs: rec {
+    version = "1.7.1";
+    src = oldAttrs.src.override {
+      inherit version;
+      sha256 = "8d59a976fb773f3e6a39c85636357c4f0e242707394cadadd9814f5cbaa20e96";
+    };
+  });
+in
+
 buildPythonPackage rec {
   pname = "python-smarttub";
   version = "0.0.19";
@@ -26,7 +37,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     inflection
-    pyjwt
+    pyjwt'
     python-dateutil
   ];
 
