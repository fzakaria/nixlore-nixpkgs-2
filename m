From: "MJ Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.repl-session: 0.2.0 -> 0.3.1
Date: Sat, 12 Dec 2026 23:10:06 +0000
Message-ID: <601583.patch.22620792c4a6@nixpkgs.nixlore.dev>
In-Reply-To: <601583@nixpkgs.nixlore.dev>
References: <601583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601583/commits/22620792c4a691475e3add4d22c293759770bb13
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/repl-session/default.nix    | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/repl-session/default.nix b/pkgs/development/python-modules/repl-session/default.nix
index 1d570ec3c5fd..0fb058c66b54 100644
--- a/pkgs/development/python-modules/repl-session/default.nix
+++ b/pkgs/development/python-modules/repl-session/default.nix
@@ -3,38 +3,42 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  argh,
+  click,
   msgspec,
   pexpect,
+  pyyaml,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "repl-session";
-  version = "0.2.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
     repo = "repl-session";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U3BiPyspDG0cSo6/3PvZ7++FNObWYVj/BHoT+f7CNXg=";
+    hash = "sha256-8Uz2hj/WcMQYKGYk/UobiMVwG4TPPWlp9PsavTRA5Bs=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    argh
+    click
     msgspec
     pexpect
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [
     "repl_session"
   ];
 
-  # upstream has no tests
-  doCheck = false;
-
   meta = {
     description = "Runs a session with a Read-Eval-Print-Loop (REPL)";
     homepage = "https://github.com/entangled/repl-session";
