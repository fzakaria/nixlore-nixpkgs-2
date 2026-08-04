From: "Kai" <nankeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyinfra: 3.10.0 -> 3.11.3
Date: Tue, 04 Aug 2026 23:50:37 +0000
Message-ID: <549338.patch.b72663850667@nixpkgs.nixlore.dev>
In-Reply-To: <549338@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338/commits/b7266385066750c97bb63f429a2e7956788811b7
X-GitHub-Login: nankeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinfra/default.nix            | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index dad5692ec519..465c428fb6fb 100644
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
@@ -16,8 +16,11 @@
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
@@ -29,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyinfra";
-  version = "3.10.0";
+  version = "3.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyinfra-dev";
     repo = "pyinfra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b1z6ZHt/fbDplJXZMx3/Ao/I9f4KHJcG1hmnWCLJJwY=";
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
@@ -53,9 +56,11 @@ buildPythonPackage (finalAttrs: {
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
