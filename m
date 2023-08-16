From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.awkward-cpp: add ninja build dependency
Date: Wed, 16 Aug 2023 23:50:38 +0000
Message-ID: <249648.patch.57b6095d584e@nixpkgs.nixlore.dev>
In-Reply-To: <249648@nixpkgs.nixlore.dev>
References: <249648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249648/commits/57b6095d584eeac62e557f61841f624aa0381ece
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward-cpp/default.nix | 2 ++
 pkgs/top-level/python-packages.nix                      | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/awkward-cpp/default.nix b/pkgs/development/python-modules/awkward-cpp/default.nix
index a32ff89555ce..5dd902bcb968 100644
--- a/pkgs/development/python-modules/awkward-cpp/default.nix
+++ b/pkgs/development/python-modules/awkward-cpp/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , pythonOlder
 , cmake
+, ninja
 , numpy
 , pybind11
 , scikit-build-core
@@ -23,6 +24,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cmake
+    ninja
     pybind11
     scikit-build-core
   ] ++ scikit-build-core.optional-dependencies.pyproject;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15c38e86f93d..0fa4ade5cd36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -900,7 +900,7 @@ self: super: with self; {
   awkward = callPackage ../development/python-modules/awkward { };
 
   awkward-cpp = callPackage ../development/python-modules/awkward-cpp {
-    inherit (pkgs) cmake;
+    inherit (pkgs) cmake ninja;
   };
 
   aws-adfs = callPackage ../development/python-modules/aws-adfs { };
