From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.audio-metadata: prepare for running the tests
Date: Sun, 22 Jan 2023 10:00:52 +0000
Message-ID: <212066.patch.4a05ecfd664b@nixpkgs.nixlore.dev>
In-Reply-To: <212066@nixpkgs.nixlore.dev>
References: <212066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212066/commits/4a05ecfd664b120aa3c4df96ded0c0ec10f4f7ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/audio-metadata/default.nix | 32 +++++++++++++------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/audio-metadata/default.nix b/pkgs/development/python-modules/audio-metadata/default.nix
index a96983732cd8..d1d6de0bcba8 100644
--- a/pkgs/development/python-modules/audio-metadata/default.nix
+++ b/pkgs/development/python-modules/audio-metadata/default.nix
@@ -1,34 +1,48 @@
 { lib
-, buildPythonPackage
-, fetchPypi
 , attrs
 , bidict
 , bitstruct
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
 , more-itertools
+, poetry-core
 , pprintpp
-, tbm-utils
-, pythonRelaxDepsHook
 , pythonOlder
+, pythonRelaxDepsHook
+, tbm-utils
 }:
 
 buildPythonPackage rec {
   pname = "audio-metadata";
   version = "0.11.1";
-  format = "setuptools";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "9e7ba79d49cf048a911d5f7d55bb2715c10be5c127fe5db0987c5fe1aa7335eb";
+  src = fetchFromGitHub {
+    owner = "thebigmunch";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-5ZX4HwbuB9ZmFfHuxaMCrn3R7/znuDsoyqqLql2Nizg=";
   };
 
+  patches = [
+    # Switch to poetry-core, https://github.com/thebigmunch/audio-metadata/pull/41
+    (fetchpatch {
+      name = "switch-to-poetry-core.patch";
+      url = "https://github.com/thebigmunch/audio-metadata/commit/dfe91a69ee37e9dcefb692165eb0f9cd36a7e5b8.patch";
+      hash = "sha256-ut3mqgZQu0YFbsTEA13Ch0+aSNl17ndMV0fuIu3n5tc=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "attrs"
     "more-itertools"
   ];
 
   nativeBuildInputs = [
+    poetry-core
     pythonRelaxDepsHook
   ];
 
@@ -41,7 +55,7 @@ buildPythonPackage rec {
     tbm-utils
   ];
 
-  # No tests
+  # Tests require ward which is not ready to be used
   doCheck = false;
 
   pythonImportsCheck = [
