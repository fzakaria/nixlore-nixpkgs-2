From: "firefly-cpp" <iztok@iztok-jr-fister.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.nianet: 1.1.1 -> 1.1.4
Date: Fri, 16 Dec 2022 13:16:54 +0000
Message-ID: <206400.patch.085b1e88e2d2@nixpkgs.nixlore.dev>
In-Reply-To: <206400@nixpkgs.nixlore.dev>
References: <206400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206400/commits/085b1e88e2d265b2e31c61c8cb7b3c42d994bec7
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nianet/default.nix         | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/nianet/default.nix b/pkgs/development/python-modules/nianet/default.nix
index ecd132e5fb44..1e893edba101 100644
--- a/pkgs/development/python-modules/nianet/default.nix
+++ b/pkgs/development/python-modules/nianet/default.nix
@@ -8,12 +8,13 @@
 , pytestCheckHook
 , pythonOlder
 , scikit-learn
+, toml-adapt
 , torch
 }:
 
 buildPythonPackage rec {
-  pname = "nianet";
-  version = "1.1.1";
+  pname = "NiaNet";
+  version = "1.1.4";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -21,11 +22,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "SasoPavlic";
     repo = pname;
-    rev = "Latest";
-    sha256 = "sha256-df3kOWs17fT74dyKF2ZqPNOhMeH8yDEDkJOsMtFNHsM=";
+    rev = "version_1.1.4";
+    sha256 = "sha256-FZipl6Z9AfiL6WH0kvUn8bVxt8JLdDVlmTSqnyxe0nY=";
   };
 
   nativeBuildInputs = [
+    toml-adapt
     poetry-core
   ];
 
@@ -36,11 +38,15 @@ buildPythonPackage rec {
     torch
   ];
 
-  # no serious tests | some tests are incorrect | skip for now
-  # reported to the upstream
-  #checkInputs = [
-  #  pytestCheckHook
-  #];
+  # create niapy and torch dep version consistent
+  preBuild = ''
+    toml-adapt -path pyproject.toml -a change -dep niapy -ver X
+    toml-adapt -path pyproject.toml -a change -dep torch -ver X
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "nianet"
