From: "JB Gosselin" <1536838+jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-recording: 0.12.2 -> 0.13.0
Date: Mon, 28 Aug 2023 19:23:23 +0000
Message-ID: <252032.patch.2872237cb292@nixpkgs.nixlore.dev>
In-Reply-To: <252032@nixpkgs.nixlore.dev>
References: <252032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252032/commits/2872237cb292fdfb39f109e103fdcd1f928ae229
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-recording/default.nix          | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-recording/default.nix b/pkgs/development/python-modules/pytest-recording/default.nix
index 87c0e8d33a026..7a53cbbba882e 100644
--- a/pkgs/development/python-modules/pytest-recording/default.nix
+++ b/pkgs/development/python-modules/pytest-recording/default.nix
@@ -5,8 +5,8 @@
 # install dependencies
 , pytest
 , vcrpy
-, attrs
 # test dependencies
+, hatchling
 , pytestCheckHook
 , pytest-httpbin
 , pytest-mock
@@ -15,22 +15,23 @@
 
 buildPythonPackage rec {
   pname = "pytest-recording";
-  version = "0.12.2";
+  version = "0.13.0";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "kiwicom";
     repo = "pytest-recording";
     rev = "v${version}";
-    hash = "sha256-nivwxaW8AIrBtPkzPJYfxlPxWn2NuYcaMry/IrBnnl0=";
+    hash = "sha256-SCHdzii6GYVWVY7MW/IW6CNZMuu5h/jXEj49P0jvhoE=";
   };
 
   buildInputs = [
+    hatchling
     pytest
   ];
 
   propagatedBuildInputs = [
     vcrpy
-    attrs
   ];
 
   __darwinAllowLocalNetworking = true;
