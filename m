From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Wed, 04 May 2022 17:43:58 +0000
Message-ID: <171558.patch.21e569e20392@nixpkgs.nixlore.dev>
In-Reply-To: <171558@nixpkgs.nixlore.dev>
References: <171558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171558/commits/21e569e2039280ec7509138be72e334267f5fd6f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/validobj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validobj/default.nix b/pkgs/development/python-modules/validobj/default.nix
index 68a3214969d7..767f573ace16 100644
--- a/pkgs/development/python-modules/validobj/default.nix
+++ b/pkgs/development/python-modules/validobj/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   version = "0.5.1";
   format = "pyproject";
 
-  # tests are missing from the PyPi tarball
   src = fetchPypi {
     inherit pname version;
     sha256 = "430b0b56931a2cebdb857a9fe9da2467c06a3b4db37b728e7f1a8706e8887705";
@@ -19,9 +18,10 @@ buildPythonPackage rec {
 
   buildInputs = [ flit ];
 
-  pythonImportsCheck = [ "validobj" ];
   checkInputs = [ hypothesis pytestCheckHook ];
 
+  pythonImportsCheck = [ "validobj" ];
+
   meta = with lib; {
     description = "Validobj is library that takes semistructured data (for example JSON and YAML configuration files) and converts it to more structured Python objects";
     homepage = "https://github.com/Zaharid/validobj";
