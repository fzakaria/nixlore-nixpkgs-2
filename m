From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.slimit: mark as disabled
Date: Sun, 09 May 2021 14:48:15 +0000
Message-ID: <122354.patch.d7e19dbe56ce@nixpkgs.nixlore.dev>
In-Reply-To: <122354@nixpkgs.nixlore.dev>
References: <122354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122354/commits/d7e19dbe56cecdcba3f89b1706f1debf0685bef8
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slimit/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slimit/default.nix b/pkgs/development/python-modules/slimit/default.nix
index 30654bd03f61..bf1cd6b53df9 100644
--- a/pkgs/development/python-modules/slimit/default.nix
+++ b/pkgs/development/python-modules/slimit/default.nix
@@ -1,9 +1,20 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k, fetchpatch, python, ply }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, fetchpatch
+, python
+, ply
+, pythonAtLeast }:
 
 buildPythonPackage rec {
   pname = "slimit";
   version = "0.8.1";
 
+  # Unmaintained; last release in 2013, doesn't support python changes
+  # introduced in python3.9
+  disabled = pythonAtLeast "3.9";
+
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
