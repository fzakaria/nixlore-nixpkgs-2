From: "Kai" <nankeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyinfra: 3.9.2 -> 3.11.3
Date: Tue, 04 Aug 2026 23:50:35 +0000
Message-ID: <549338.patch.5c5c068e362f@nixpkgs.nixlore.dev>
In-Reply-To: <549338@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338/commits/5c5c068e362f7c203ea7c4a52c5662a2d8b99fc2
X-GitHub-Login: nankeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinfra/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index bf32a81b7fc0..465c428fb6fb 100644
--- a/pkgs/development/python-modules/pyinfra/default.nix
+++ b/pkgs/development/python-modules/pyinfra/default.nix
@@ -8,7 +8,7 @@
   uv-dynamic-versioning,
 
   # dependencies
-  click,
+  cyclopts,
   distro,
   gevent,
   jinja2,
@@ -16,12 +16,15 @@
   paramiko,
   pydantic,
   python-dateutil,
+  pythonOlder,
+  rich,
   typeguard,
   types-paramiko,
+  typing-extensions,
 
   # tests
   freezegun,
-  pyinfra-testgen,
+  pyinfra-testing,
   pytest-testinfra,
   pytestCheckHook,
   versionCheckHook,
@@ -29,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyinfra";
-  version = "3.9.2";
+  version = "3.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyinfra-dev";
     repo = "pyinfra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5qgPfBtPqysEtNCLFAgGAxlVK/CRH9VYmiC/98VWomI=";
+    hash = "sha256-TUv2rcXbuSdGgBtDldKsoGatnPPYNzGgLVxFd9fp5iw=";
   };
 
   build-system = [
@@ -45,7 +48,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    click
+    cyclopts
     distro
     gevent
     jinja2
@@ -53,14 +56,16 @@ buildPythonPackage (finalAttrs: {
     paramiko
     pydantic
     python-dateutil
+    rich
     typeguard
     types-paramiko
-  ];
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [ typing-extensions ];
 
   nativeCheckInputs = [
     freezegun
-    pyinfra-testgen
     pytest-testinfra
+    pyinfra-testing
     pytestCheckHook
     versionCheckHook
   ];
