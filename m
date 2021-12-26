From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikitimage: 0.18.3 -> 0.19.1
Date: Sun, 26 Dec 2021 11:54:58 +0000
Message-ID: <152219.patch.1f4d200fd6b0@nixpkgs.nixlore.dev>
In-Reply-To: <152219@nixpkgs.nixlore.dev>
References: <152219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152219/commits/1f4d200fd6b0eabc71f02b609cd08a93c9f09e96
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-image/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
index b06c1cb5db48..813de009290f 100644
--- a/pkgs/development/python-modules/scikit-image/default.nix
+++ b/pkgs/development/python-modules/scikit-image/default.nix
@@ -4,6 +4,7 @@
 , buildPythonPackage
 , python
 , cython
+, pythran
 , numpy
 , scipy
 , matplotlib
@@ -22,18 +23,19 @@ let
   installedPackageRoot = "${builtins.placeholder "out"}/${python.sitePackages}";
 in buildPythonPackage rec {
   pname = "scikit-image";
-  version = "0.18.3";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "0a2h3bw5rkk23k4r04qc9maccg00nddssd7lfsps8nhp5agk1vyh";
+    sha256 = "09wy21zcq03grb0lj35pp46l44qp08a9q9ijkglqa428f3wp7nma";
   };
 
   patches = [ ./add-testing-data.patch ];
 
-  nativeBuildInputs = [ cython ];
+  # pythran isn't necessary for building but is imported in `setup.py`.
+  nativeBuildInputs = [ cython pythran ];
 
   propagatedBuildInputs = [
     cloudpickle
