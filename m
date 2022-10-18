From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.gdown: disable on older Python releases
Date: Tue, 18 Oct 2022 03:57:00 +0000
Message-ID: <196522.patch.9332419a1d58@nixpkgs.nixlore.dev>
In-Reply-To: <196522@nixpkgs.nixlore.dev>
References: <196522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196522/commits/9332419a1d5840be380e10821f3d78538a5ac7c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdown/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index e589d04894b4..f50fbc7ed473 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -7,6 +7,7 @@
 , tqdm
 , setuptools
 , six
+, pythonOlder
 }:
 
 buildPythonApplication rec {
@@ -14,9 +15,11 @@ buildPythonApplication rec {
   version = "4.5.2";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-YhYzlsBJegYXOnuV/IH0feIXl//EY79GFskHmSZsYcM=";
+    hash = "sha256-YhYzlsBJegYXOnuV/IH0feIXl//EY79GFskHmSZsYcM=";
   };
 
   propagatedBuildInputs = [
@@ -26,8 +29,7 @@ buildPythonApplication rec {
     tqdm
     setuptools
     six
-  ]
-  ++ requests.optional-dependencies.socks;
+  ] ++ requests.optional-dependencies.socks;
 
   checkPhase = ''
     $out/bin/gdown --help > /dev/null
