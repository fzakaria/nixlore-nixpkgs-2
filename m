From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.localstack-ext: add changelog to meta
Date: Wed, 28 Dec 2022 19:22:36 +0000
Message-ID: <208141.patch.afa90c74e1cf@nixpkgs.nixlore.dev>
In-Reply-To: <208141@nixpkgs.nixlore.dev>
References: <208141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208141/commits/afa90c74e1cfad3787c36b05b07f7452d88ed4a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/localstack-ext/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
index 1947467c0ec8..f258d00bb92d 100644
--- a/pkgs/development/python-modules/localstack-ext/default.nix
+++ b/pkgs/development/python-modules/localstack-ext/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-zMGKGTKomduydhOAxfif/Caf1QJiG2mxig4a+789SJc=";
+    hash = "sha256-zMGKGTKomduydhOAxfif/Caf1QJiG2mxig4a+789SJc=";
   };
 
   postPatch = ''
@@ -33,8 +33,7 @@ buildPythonPackage rec {
     cat setup.cfg
 
     substituteInPlace setup.cfg \
-      --replace "dill==0.3.2" "dill~=0.3.0" \
-      --replace "requests>=2.20.0,<2.26" "requests~=2.20"
+      --replace "dill==0.3.2" "dill~=0.3.0"
   '';
 
   propagatedBuildInputs = [
@@ -48,7 +47,9 @@ buildPythonPackage rec {
     tabulate
   ];
 
-  pythonImportsCheck = [ "localstack_ext" ];
+  pythonImportsCheck = [
+    "localstack_ext"
+  ];
 
   # No tests in repo
   doCheck = false;
@@ -60,6 +61,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Extensions for LocalStack";
     homepage = "https://github.com/localstack/localstack";
+    changelog = "https://github.com/localstack/localstack/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ jonringer ];
   };
