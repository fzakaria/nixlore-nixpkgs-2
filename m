From: "Oleg Pykhalov" <go.wigust@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitAndTools.gita: enable tests
Date: Thu, 28 May 2020 07:06:25 +0000
Message-ID: <89085.patch.a34547730f65@nixpkgs.nixlore.dev>
In-Reply-To: <89085@nixpkgs.nixlore.dev>
References: <89085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89085/commits/a34547730f65dc0f9e2199a354a6ed2350ef0aba
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/gita/default.nix            | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/gita/default.nix b/pkgs/applications/version-management/git-and-tools/gita/default.nix
index d1a948f44e0f..5fe6b34fd3b5 100644
--- a/pkgs/applications/version-management/git-and-tools/gita/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gita/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonApplication
 , fetchFromGitHub
+, git
+, pytest
 , pyyaml
 , setuptools
 , installShellFiles
@@ -24,6 +26,23 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  postUnpack = ''
+    for case in "\n" ""; do
+        substituteInPlace source/tests/test_main.py \
+         --replace "'gita$case'" "'source$case'"
+    done
+  '';
+
+  checkInputs = [
+    git
+    pytest
+  ];
+
+  checkPhase = ''
+    git init
+    pytest tests
+  '';
+
   postInstall = ''
     installShellCompletion --bash --name gita ${src}/.gita-completion.bash
   '';
