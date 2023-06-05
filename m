From: "Daniel Wheeler" <daniel.wheeler2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sfepy: 2022.3 -> 2023.1
Date: Mon, 05 Jun 2023 16:49:05 +0000
Message-ID: <236113.patch.7afe3ce0b073@nixpkgs.nixlore.dev>
In-Reply-To: <236113@nixpkgs.nixlore.dev>
References: <236113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236113/commits/7afe3ce0b073cd417b18b3651979efb275ec6c81
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sfepy/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
index 6540ca851c98..7b981be99557 100644
--- a/pkgs/development/python-modules/sfepy/default.nix
+++ b/pkgs/development/python-modules/sfepy/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "sfepy";
-  version = "2022.3";
+  version = "2023.1";
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "sfepy";
     repo = "sfepy";
     rev = "release_${version}";
-    hash = "sha256-6AhyO6LRG6N62ZAoPCZpRKu4ZBzj9IHkurhKFIPFAJI=";
+    hash = "sha256-PuU6DL9zftHltpYI9VZQzKGIP8l9UUU8GVChrHtpNM0=";
   };
 
   propagatedBuildInputs = [
@@ -47,9 +47,6 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    # broken tests
-    rm sfepy/tests/test_meshio.py
-
     # slow tests
     rm sfepy/tests/test_io.py
     rm sfepy/tests/test_elasticity_small_strain.py
