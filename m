From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.conda: 4.3.16 -> 4.14.0
Date: Mon, 08 Aug 2022 16:07:06 +0000
Message-ID: <185678.patch.76859bf1c631@nixpkgs.nixlore.dev>
In-Reply-To: <185678@nixpkgs.nixlore.dev>
References: <185678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185678/commits/76859bf1c6315d3486217a31a31b26bf0a9929b8
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conda/default.nix          | 35 +++++++++++++------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
index 5f1b56cbcde4..9033e5462bd4 100644
--- a/pkgs/development/python-modules/conda/default.nix
+++ b/pkgs/development/python-modules/conda/default.nix
@@ -1,11 +1,13 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pycosat
 , requests
 , ruamel-yaml
 , isPy3k
 , enum34
+, pytestCheckHook
+, ruamel-yaml-conda
 }:
 
 # Note: this installs conda as a library. The application cannot be used.
@@ -13,22 +15,35 @@
 
 buildPythonPackage rec {
   pname = "conda";
-  version = "4.3.16";
+  version = "4.14.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "a91ef821343dea3ba9670f3d10b36c1ace4f4c36d70c175d8fc8886e94285953";
+  src = fetchFromGitHub {
+    owner = "conda";
+    repo = "conda";
+    rev = version;
+    sha256 = "sha256-nmQP6K2eyT0t7KKKSE4hUVsxIhMoCCEpN5ktcs5I+Sk=";
   };
 
-  propagatedBuildInputs = [ pycosat requests ruamel-yaml ] ++ lib.optional (!isPy3k) enum34;
+  postPatch = ''
+    echo ${version} > conda/.version
+  '';
 
-  # No tests
-  doCheck = false;
+  propagatedBuildInputs = [
+    pycosat
+    requests
+    ruamel-yaml
+    ruamel-yaml-conda
+  ] ++ lib.optional (!isPy3k) enum34;
 
-  meta = {
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "conda" ];
+
+  meta = with lib; {
     description = "OS-agnostic, system-level binary package manager";
     homepage = "https://github.com/conda/conda";
-    license = lib.licenses.bsd3;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ onny ];
   };
 
 }
