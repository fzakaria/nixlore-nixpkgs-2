From: "Charles Baynham" <c.baynham@imperial.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Correct hash
Date: Sun, 23 Apr 2023 16:55:06 +0000
Message-ID: <227839.patch.0babeeb84690@nixpkgs.nixlore.dev>
In-Reply-To: <227839@nixpkgs.nixlore.dev>
References: <227839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227839/commits/0babeeb84690e9adc54536aa92e3eac49938b5d5
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qasync/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index 5afe1f6b10a3..f88398bd3f62 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -5,6 +5,7 @@
 , diff-cover
 , pytest-mock
 , pytestCheckHook
+, pyqt5
 , pip
 , virtualenv
 }:
@@ -12,19 +13,19 @@
 buildPythonPackage rec {
   pname = "qasync";
   version = "0.24.0";
-  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-brmQtp304VutiZ6oaNxGVyw/dTOXNWY7gd55sG8X65o=";
+    hash = "sha256-5YPRw64g/RLpCN7jWMUncJtIDnjVf7cu5XqUCXMH2Vk=";
   };
 
   nativeBuildInputs = [  ];
 
   propagatedBuildInput = [
     pip
+    pyqt5
   ];
 
   nativeCheckInputs = [
