From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trio: 0.22.0 -> 0.22.2
Date: Wed, 16 Aug 2023 21:09:43 +0000
Message-ID: <249622.patch.f65bb01566ee@nixpkgs.nixlore.dev>
In-Reply-To: <249622@nixpkgs.nixlore.dev>
References: <249622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249622/commits/f65bb01566ee8e38b45311a737483d8cfde81058
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trio/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index fb985e890a77..f7d88cb5892c 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "trio";
-  version = "0.22.0";
+  version = "0.22.2";
   format = "setuptools";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zmjxxUAKR7E3xaTecsfJAb1OeiT73r/ptB3oxsBOqs8=";
+    hash = "sha256-OIfPGMi8yJRDNCAwVGg4jax2ky6WaK+hxJqjgGtqzLM=";
   };
 
   propagatedBuildInputs = [
@@ -51,8 +51,10 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    substituteInPlace trio/tests/test_subprocess.py \
+    substituteInPlace trio/_tests/test_subprocess.py \
       --replace "/bin/sleep" "${coreutils}/bin/sleep"
+
+    export HOME=$(mktemp -d)
   '';
 
   # It appears that the build sandbox doesn't include /etc/services, and these tests try to use it.
@@ -68,6 +70,7 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [
     "-W" "ignore::DeprecationWarning"
+    "-p" "trio._tests.pytest_plugin"
   ];
 
   meta = {
