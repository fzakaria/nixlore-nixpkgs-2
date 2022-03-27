From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.s3-credentials: add pythonImportsCheck
Date: Sun, 27 Mar 2022 03:52:36 +0000
Message-ID: <165909.patch.c5914daa9f80@nixpkgs.nixlore.dev>
In-Reply-To: <165909@nixpkgs.nixlore.dev>
References: <165909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165909/commits/c5914daa9f80bef4669909f5d9879c2869c67dad
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/s3-credentials/default.nix        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/s3-credentials/default.nix b/pkgs/development/python-modules/s3-credentials/default.nix
index 61af119aaaa8..dd142cd09c79 100644
--- a/pkgs/development/python-modules/s3-credentials/default.nix
+++ b/pkgs/development/python-modules/s3-credentials/default.nix
@@ -13,13 +13,15 @@
 buildPythonPackage rec {
   pname = "s3-credentials";
   version = "0.10";
+  format = "setuptools";
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "simonw";
-    repo = "${pname}";
-    rev = "${version}";
-    sha256 = "sha256-JgqKmZG3K4JwQ1Bzw2oll/LQ1njA9wFhX0/uYr9XjAU=";
+    repo = pname;
+    rev = version;
+    hash = "sha256-JgqKmZG3K4JwQ1Bzw2oll/LQ1njA9wFhX0/uYr9XjAU=";
   };
 
   propagatedBuildInputs = [
@@ -34,6 +36,10 @@ buildPythonPackage rec {
     pytest-mock
   ];
 
+  pythonImportsCheck = [
+    "s3_credentials"
+  ];
+
   meta = with lib; {
     description = "Python CLI utility for creating credentials for accessing S3 buckets";
     homepage = "https://github.com/simonw/s3-credentials";
