From: "York Wong" <965612+ethinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libtmux: fix disabledTestPaths in darwin
Date: Thu, 16 Mar 2023 16:06:21 +0000
Message-ID: <221506.patch.71f6a7411018@nixpkgs.nixlore.dev>
In-Reply-To: <221506@nixpkgs.nixlore.dev>
References: <221506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221506/commits/71f6a7411018ede393e714f4b7f1383ca8ca2fc8
X-GitHub-Login: ethinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: York Wong <965612+ethinx@users.noreply.github.com>
---
 maintainers/maintainer-list.nix                     | 6 ++++++
 pkgs/development/python-modules/libtmux/default.nix | 3 ++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3db5bdef519f..cbf780aefe97 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4658,6 +4658,12 @@
     github = "ethindp";
     githubId = 8030501;
   };
+  ethinx = {
+    email = "eth2net@gmail.com";
+    github = "ethinx";
+    githubId = 965612;
+    name = "York Wong";
+  };
   Etjean = {
     email = "et.jean@outlook.fr";
     github = "Etjean";
diff --git a/pkgs/development/python-modules/libtmux/default.nix b/pkgs/development/python-modules/libtmux/default.nix
index aa026a98eb32..997f4b87642c 100644
--- a/pkgs/development/python-modules/libtmux/default.nix
+++ b/pkgs/development/python-modules/libtmux/default.nix
@@ -46,7 +46,8 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = lib.optionals stdenv.isDarwin [
-    "test_test.py"
+    "tests/test_test.py"
+    "tests/legacy_api/test_test.py"
   ];
 
   pythonImportsCheck = [ "libtmux" ];
