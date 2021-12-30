From: "Alexander Tsvyashchenko" <ndl@endl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Fixed basic checks failures on Darwin.
Date: Thu, 30 Dec 2021 17:23:23 +0000
Message-ID: <152754.patch.d9f009374b14@nixpkgs.nixlore.dev>
In-Reply-To: <152754@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754/commits/d9f009374b141656b48400dda4cc9dbd930b115e
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elegy/default.nix | 4 ----
 pkgs/development/python-modules/objax/default.nix | 4 +++-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/elegy/default.nix b/pkgs/development/python-modules/elegy/default.nix
index b97761b17531..016f5ab6ebfe 100644
--- a/pkgs/development/python-modules/elegy/default.nix
+++ b/pkgs/development/python-modules/elegy/default.nix
@@ -6,8 +6,6 @@
 , deepmerge
 , dm-haiku
 , poetry
-, pytest
-, pytestcov
 , pyyaml
 , tables
 , tabulate
@@ -31,8 +29,6 @@ buildPythonPackage rec {
 
   buildInputs = [
     poetry
-    pytest
-    pytestcov
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/objax/default.nix b/pkgs/development/python-modules/objax/default.nix
index 23f82cf68c79..fb48f9141e2a 100644
--- a/pkgs/development/python-modules/objax/default.nix
+++ b/pkgs/development/python-modules/objax/default.nix
@@ -7,7 +7,7 @@
 , parameterized
 , pillow
 , scipy
-, tensorflow-tensorboard_2
+, tensorflow-tensorboard_2 ? null
 }:
 
 buildPythonPackage rec {
@@ -40,5 +40,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/objax";
     license = licenses.asl20;
     maintainers = with maintainers; [ ndl ];
+    # Darwin doesn't have `tensorflow-tensorboard_2` which is required by wheel deps.
+    platforms = [ "aarch64-linux" "x86_64-linux" ];
   };
 }
