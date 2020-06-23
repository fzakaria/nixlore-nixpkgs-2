From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tinycss2: fix failing tests
Date: Tue, 23 Jun 2020 15:10:38 +0000
Message-ID: <91364.patch.317e4261893f@nixpkgs.nixlore.dev>
In-Reply-To: <91364@nixpkgs.nixlore.dev>
References: <91364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91364/commits/317e4261893f8178ba9f6f5c4784503c34587c37
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinycss2/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
index 2d8581cfb907..6b2fa376c0ca 100644
--- a/pkgs/development/python-modules/tinycss2/default.nix
+++ b/pkgs/development/python-modules/tinycss2/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, pythonOlder, fetchPypi
+{ lib, buildPythonPackage, pythonOlder, fetchPypi, fetchpatch
 , webencodings
 , pytest, pytestrunner, pytestcov, pytest-flake8, pytest-isort }:
 
@@ -12,7 +12,14 @@ buildPythonPackage rec {
     sha256 = "1kw84y09lggji4krkc58jyhsfj31w8npwhznr7lf19d0zbix09v4";
   };
 
-  patches = [ ./remove-redundant-dependency.patch ];
+  patches = [
+    ./remove-redundant-dependency.patch
+    # fixes tests, remove this patch on next version bump
+    (fetchpatch {
+      url = "https://github.com/Kozea/tinycss2/commit/6556604fb98c2153412384d6f0f705db2da1aa60.patch";
+      sha256 = "1srvdzg1bak65fawd611rlskcgn5abmwmyjnk8qrrrasr554bc59";
+    })
+  ];
 
   propagatedBuildInputs = [ webencodings ];
 
