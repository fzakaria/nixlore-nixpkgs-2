From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.python-keycloak: 0.27.0 -> 2.6.0
Date: Wed, 26 Oct 2022 11:39:07 +0000
Message-ID: <197892.patch.3d6feffdc461@nixpkgs.nixlore.dev>
In-Reply-To: <197892@nixpkgs.nixlore.dev>
References: <197892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197892/commits/3d6feffdc4611a657e3d7a4d62e94bcf81f320cd
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-keycloak/default.nix               | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-keycloak/default.nix b/pkgs/development/python-modules/python-keycloak/default.nix
index 0d2be6a4d145..d39e1085c78f 100644
--- a/pkgs/development/python-modules/python-keycloak/default.nix
+++ b/pkgs/development/python-modules/python-keycloak/default.nix
@@ -2,32 +2,41 @@
 , buildPythonPackage
 , fetchFromGitHub
 , requests
+, requests-toolbelt
+, urllib3
 , python-jose
-, httmock
-, unittestCheckHook
+, poetry-core
 }:
 
 buildPythonPackage rec {
   pname = "python-keycloak";
-  version = "0.27.0";
+  version = "2.6.0";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "marcospereirampj";
     repo = "python-keycloak";
-    rev = version;
-    sha256 = "sha256-XCOfzzUs0K5/peprgpEXY2pX6wYOF7hg9ec1XPEYHCI=";
+    rev = "v${version}";
+    sha256 = "sha256-cuj0gJlZDkbJ2HRSMcQvO4nxpjw65CKGEpWCL5sucvg=";
   };
 
-  propagatedBuildInputs = [
-    requests
-    python-jose
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'version = "0.0.0"' 'version = "${version}"'
+  '';
+
+  buildInputs = [
+    poetry-core
   ];
 
-  checkInputs = [
-    unittestCheckHook
-    httmock
+  propagatedBuildInputs = [
+    python-jose
+    urllib3
+    requests
+    requests-toolbelt
   ];
 
+  doTest = false;  # test fixtures require a running keycloak instance
   pythonImportsCheck = [ "keycloak" ];
 
   meta = with lib; {
