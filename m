From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mss: 7.0.1 -> 9.0.1
Date: Fri, 30 Jun 2023 18:13:21 +0000
Message-ID: <240772.patch.c8c9b781221e@nixpkgs.nixlore.dev>
In-Reply-To: <240772@nixpkgs.nixlore.dev>
References: <240772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240772/commits/c8c9b781221e365816cf6dd2509df63dfbe57d55
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/BoboTiG/python-mss/blob/v9.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/mss/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mss/default.nix b/pkgs/development/python-modules/mss/default.nix
index a707ccefda1a..6a82bffaa6c0 100644
--- a/pkgs/development/python-modules/mss/default.nix
+++ b/pkgs/development/python-modules/mss/default.nix
@@ -6,22 +6,24 @@
 
 buildPythonPackage rec {
   pname = "mss";
-  version = "7.0.1";
+  version = "9.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8UzuUokDw7AdO48SCc1JhCL3Hj0NLZLFuTPt07l3ICI=";
+    hash = "sha256-bre5AIzydCiBH6M66zXzM024Hj98wt1J7HxuWpSznxI=";
   };
 
-  # By default it attempts to build Windows-only functionality
   prePatch = ''
-    rm mss/windows.py
+    # By default it attempts to build Windows-only functionality
+    rm src/mss/windows.py
   '';
 
   # Skipping tests due to most relying on DISPLAY being set
+  doCheck = false;
+
   pythonImportsCheck = [
     "mss"
   ];
@@ -29,6 +31,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Cross-platform multiple screenshots module";
     homepage = "https://github.com/BoboTiG/python-mss";
+    changelog = "https://github.com/BoboTiG/python-mss/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ austinbutler ];
   };
