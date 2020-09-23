From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python: pamqp: 2.3.0 -> 3.0.1"
Date: Wed, 23 Sep 2020 20:03:11 +0000
Message-ID: <98588.patch.856737025062@nixpkgs.nixlore.dev>
In-Reply-To: <98588@nixpkgs.nixlore.dev>
References: <98588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98588/commits/856737025062ccc71cf3c5d73e2ce8d73fa50714
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No version of pythonPackages.rabbitpy currently exists that supports 3.0.1

This reverts commit 4250cdeee909dc9038b9048d82d19c52488a93c7.

(cherry picked from commit 178d1b119cb0aad2d6157cb4a336bf4679da3cf8)
---
 pkgs/development/python-modules/pamqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pamqp/default.nix b/pkgs/development/python-modules/pamqp/default.nix
index 8353e8d7895f..09cda2797300 100644
--- a/pkgs/development/python-modules/pamqp/default.nix
+++ b/pkgs/development/python-modules/pamqp/default.nix
@@ -9,12 +9,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "3.0.1";
+  version = "2.3.0";
   pname = "pamqp";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0a9b49bde3f554ec49b47ebdb789133979985f24d5f4698935ed589a2d4392a4";
+    sha256 = "1s4lwbsiikz3czqad7jarb7k303q0wamla0rirghvwl9bslgbl2w";
   };
 
   buildInputs = [ mock nose pep8 pylint mccabe ];
