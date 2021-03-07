From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/79] pythonPackages.google-cloud-speech: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:01:12 +0000
Message-ID: <115365.patch.7518dacf23e7@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/7518dacf23e7309cc35a1d440fb06eafe67aa3b2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-speech/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-speech/default.nix b/pkgs/development/python-modules/google-cloud-speech/default.nix
index 65ad31af2eb2..a187c6fd1d03 100644
--- a/pkgs/development/python-modules/google-cloud-speech/default.nix
+++ b/pkgs/development/python-modules/google-cloud-speech/default.nix
@@ -22,10 +22,10 @@ buildPythonPackage rec {
 
   checkInputs = [ mock pytestCheckHook pytest-asyncio ];
 
-  pytestFlagsArray = [
+  disabledTestPaths = [
     # requrire credentials
-    "--ignore=tests/system/gapic/v1/test_system_speech_v1.py"
-    "--ignore=tests/system/gapic/v1p1beta1/test_system_speech_v1p1beta1.py"
+    "tests/system/gapic/v1/test_system_speech_v1.py"
+    "tests/system/gapic/v1p1beta1/test_system_speech_v1p1beta1.py"
   ];
 
   pythonImportsCheck = [
