From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.scikit-optimize: fix build
Date: Sun, 14 May 2023 14:40:34 +0000
Message-ID: <231858.patch.993ae10fad0f@nixpkgs.nixlore.dev>
In-Reply-To: <231858@nixpkgs.nixlore.dev>
References: <231858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231858/commits/993ae10fad0f7707e309591c9641894451850783
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-optimize/default.nix     | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/scikit-optimize/default.nix b/pkgs/development/python-modules/scikit-optimize/default.nix
index 91eb003987f7..b0f153999986 100644
--- a/pkgs/development/python-modules/scikit-optimize/default.nix
+++ b/pkgs/development/python-modules/scikit-optimize/default.nix
@@ -2,6 +2,7 @@
 , isPy27
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch2
 , matplotlib
 , numpy
 , scipy
@@ -22,6 +23,19 @@ buildPythonPackage rec {
     sha256 = "0hsq6pmryimxc275yrcy4bv217bx7ma6rz0q6m4138bv4zgq18d1";
   };
 
+  patches = [
+    # https://github.com/scikit-optimize/scikit-optimize/pull/1166
+    (fetchpatch2 {
+      url = "https://github.com/scikit-optimize/scikit-optimize/pull/1166.patch";
+      hash = "sha256-YCxA0IQIFOJ1nZ741lGIcGsFM08HMz80mb3OalGgM/M";
+    })
+    # https://github.com/scikit-optimize/scikit-optimize/pull/1150
+    (fetchpatch2 {
+      url = "https://github.com/scikit-optimize/scikit-optimize/pull/1150.patch";
+      hash = "sha256-4OL8rIkq5jYn2X7q8RsyyPXPqUvSxFqHcZ/zoiQR/SU=";
+    })
+  ];
+
   propagatedBuildInputs = [
     matplotlib
     numpy
