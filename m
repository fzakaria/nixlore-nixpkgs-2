From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awkward: fix runtime "No module named 'setuptools'"
Date: Mon, 25 Jul 2022 14:56:18 +0000
Message-ID: <182832.patch.4785effd543a@nixpkgs.nixlore.dev>
In-Reply-To: <182832@nixpkgs.nixlore.dev>
References: <182832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182832/commits/4785effd543a42a269b5bb01aa10c04cc564e5ba
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b4bb913e9712c89fac144dc866403b84898c6c3a)
---
 pkgs/development/python-modules/awkward/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 9698b445eb87..26354dd0423b 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -7,6 +7,7 @@
 , pytestCheckHook
 , pyyaml
 , rapidjson
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -20,7 +21,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ pyyaml rapidjson ];
-  propagatedBuildInputs = [ numpy ];
+  propagatedBuildInputs = [ numpy setuptools ]; # https://github.com/scikit-hep/awkward/blob/main/requirements.txt
 
   dontUseCmakeConfigure = true;
 
@@ -28,6 +29,8 @@ buildPythonPackage rec {
   dontUseSetuptoolsCheck = true;
   disabledTestPaths = [ "tests-cuda" ];
 
+  pythonImportsCheck = [ "awkward" ];
+
   meta = with lib; {
     description = "Manipulate JSON-like data with NumPy-like idioms";
     homepage = "https://github.com/scikit-hep/awkward";
