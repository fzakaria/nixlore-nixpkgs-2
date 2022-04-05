From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.qiskit-ibmq-provider: update disable
Date: Tue, 05 Apr 2022 11:39:26 +0000
Message-ID: <167332.patch.3668f9c8d254@nixpkgs.nixlore.dev>
In-Reply-To: <167332@nixpkgs.nixlore.dev>
References: <167332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167332/commits/3668f9c8d254bcf93e0d6fbf33a9419a7cef321b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qiskit-ibmq-provider/default.nix               | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
index efcd27cd9951..ccc1c0f5b1ba 100644
--- a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
+++ b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
@@ -41,14 +41,15 @@ in
 buildPythonPackage rec {
   pname = "qiskit-ibmq-provider";
   version = "0.19.0";
+  format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = pname;
     rev = version;
-    sha256 = "sha256-ODu8OgGpzlMjRX7ebMu4DXKj6jUyohCq4Hb8aV5eWIU=";
+    hash = "sha256-ODu8OgGpzlMjRX7ebMu4DXKj6jUyohCq4Hb8aV5eWIU=";
   };
 
   propagatedBuildInputs = [
@@ -60,10 +61,6 @@ buildPythonPackage rec {
     websocket-client
   ] ++ lib.optionals withVisualization visualizationPackages;
 
-  postPatch = ''
-    substituteInPlace setup.py --replace "websocket-client>=1.0.1" "websocket-client"
-  '';
-
   # Most tests require credentials to run on IBMQ
   checkInputs = [
     pytestCheckHook
@@ -75,7 +72,10 @@ buildPythonPackage rec {
     websockets
   ] ++ lib.optionals (!withVisualization) visualizationPackages;
 
-  pythonImportsCheck = [ "qiskit.providers.ibmq" ];
+  pythonImportsCheck = [
+    "qiskit.providers.ibmq"
+  ];
+
   # These disabled tests require internet connection, aren't skipped elsewhere
   disabledTests = [
     "test_old_api_url"
