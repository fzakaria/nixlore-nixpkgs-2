From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pipx: install shell completions
Date: Wed, 02 Aug 2023 03:39:10 +0000
Message-ID: <246699.patch.59a450ddf9ea@nixpkgs.nixlore.dev>
In-Reply-To: <246699@nixpkgs.nixlore.dev>
References: <246699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246699/commits/59a450ddf9ea244f3785b355e939b13bfa543e03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/pipx/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/package-management/pipx/default.nix b/pkgs/tools/package-management/pipx/default.nix
index f74aa3bdf4ce..652a3f0d3829 100644
--- a/pkgs/tools/package-management/pipx/default.nix
+++ b/pkgs/tools/package-management/pipx/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, installShellFiles
 , python3
 }:
 
@@ -16,7 +17,9 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   nativeBuildInputs = with python3.pythonForBuild.pkgs; [
+    argcomplete
     hatchling
+    installShellFiles
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -26,6 +29,13 @@ python3.pkgs.buildPythonApplication rec {
     userpath
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd pipx \
+      --bash <(register-python-argcomplete --shell bash pipx) \
+      --fish <(register-python-argcomplete --shell fish pipx) \
+      --zsh <(register-python-argcomplete --shell zsh pipx)
+  '';
+
   nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
   ];
