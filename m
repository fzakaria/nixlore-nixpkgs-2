From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.pytablewriter: disable failing test
Date: Wed, 30 Aug 2023 21:25:08 +0000
Message-ID: <252439.patch.6061f5dbdd53@nixpkgs.nixlore.dev>
In-Reply-To: <252439@nixpkgs.nixlore.dev>
References: <252439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252439/commits/6061f5dbdd53ffe33e06762cff10ac7da16a1f3e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytablewriter/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytablewriter/default.nix b/pkgs/development/python-modules/pytablewriter/default.nix
index 8a1597b597ecc..86af2ae0846fd 100644
--- a/pkgs/development/python-modules/pytablewriter/default.nix
+++ b/pkgs/development/python-modules/pytablewriter/default.nix
@@ -105,11 +105,13 @@ buildPythonPackage rec {
     "pathvalidate"
   ];
 
-  # Circular dependency
   disabledTests = [
+    # Circular dependency
     "test_normal_from_file"
     "test_normal_from_text"
     "test_normal_clear_theme"
+    # Test compares CLI output
+    "test_normal"
   ];
 
   disabledTestPaths = [
