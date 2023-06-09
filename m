From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ruff-lsp: 0.0.27 -> 0.0.31
Date: Fri, 09 Jun 2023 15:00:00 +0000
Message-ID: <236860.patch.35fa3a9053e2@nixpkgs.nixlore.dev>
In-Reply-To: <236860@nixpkgs.nixlore.dev>
References: <236860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236860/commits/35fa3a9053e287e0b5f5dbaf97df04915eb413bd
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/ruff-lsp/releases/tag/v0.0.31
---
 .../development/python-modules/ruff-lsp/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
index 39deed3b0161..1f7f273b8df5 100644
--- a/pkgs/development/python-modules/ruff-lsp/default.nix
+++ b/pkgs/development/python-modules/ruff-lsp/default.nix
@@ -8,20 +8,20 @@
 , lsprotocol
 , hatchling
 , typing-extensions
-, unittestCheckHook
+, pytestCheckHook
 , python-lsp-jsonrpc
 }:
 
 buildPythonPackage rec {
   pname = "ruff-lsp";
-  version = "0.0.27";
+  version = "0.0.31";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version;
     pname = "ruff_lsp";
-    hash = "sha256-Mp5PX87UFUADl/INxZptTsHUBxNpaSRqdsPgRNnLCaQ=";
+    hash = "sha256-cqkHhC0xK6+x82f10V2zW+tn97Nw0QSl+2w1ZBTjg+8=";
   };
 
   postPatch = ''
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   doCheck = stdenv.isDarwin;
 
   nativeCheckInputs = [
-    unittestCheckHook
+    pytestCheckHook
     python-lsp-jsonrpc
     ruff
   ];
@@ -52,11 +52,10 @@ buildPythonPackage rec {
     "--suffix PATH : ${lib.makeBinPath [ ruff ]}"
   ];
 
-
   meta = with lib; {
-    homepage = "https://github.com/charliermarsh/ruff-lsp";
     description = "A Language Server Protocol implementation for Ruff";
-    changelog = "https://github.com/charliermarsh/ruff-lsp/releases/tag/v${version}";
+    homepage = "https://github.com/astral-sh/ruff-lsp";
+    changelog = "https://github.com/astral-sh/ruff-lsp/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ kalekseev ];
   };
