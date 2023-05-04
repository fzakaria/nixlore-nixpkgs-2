From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] python310Packages.appthreat-vulnerability-db: allow later semver releases
Date: Thu, 04 May 2023 00:41:39 +0000
Message-ID: <229780.patch.d0099d200d5a@nixpkgs.nixlore.dev>
In-Reply-To: <229780@nixpkgs.nixlore.dev>
References: <229780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229780/commits/d0099d200d5a417e42f26ead283ce99a19c7f7c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../appthreat-vulnerability-db/default.nix    | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 662f21e94cbc..17626ca23f52 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -9,6 +9,7 @@
 , packageurl-python
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
 , semver
 , tabulate
 }:
@@ -27,6 +28,22 @@ buildPythonPackage rec {
     hash = "sha256-lbaDoLEOMzMGwqBx6gBynVpXz/NM/uCJELwd4d1IEwk=";
   };
 
+  postPatch = ''
+    substituteInPlace pytest.ini \
+      --replace " --cov-append --cov-report term --cov vdb" ""
+    # https://github.com/AppThreat/vulnerability-db/pull/48
+    substituteInPlace vdb/lib/utils.py \
+      --replace "isvalid(" "is_valid("
+  '';
+
+  pythonRelaxDeps = [
+    "semver"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
     appdirs
     cvss
@@ -42,11 +59,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace pytest.ini \
-      --replace " --cov-append --cov-report term --cov vdb" ""
-  '';
-
   preCheck = ''
     export HOME=$(mktemp -d);
   '';
