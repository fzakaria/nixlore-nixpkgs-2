From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trash-cli: use installShellCompletion
Date: Thu, 30 Mar 2023 08:36:18 +0000
Message-ID: <223887.patch.ef52f6761a31@nixpkgs.nixlore.dev>
In-Reply-To: <223887@nixpkgs.nixlore.dev>
References: <223887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223887/commits/ef52f6761a31c54e7e4909fa4f2678b606c56d4f
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/trash-cli/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/trash-cli/default.nix b/pkgs/tools/misc/trash-cli/default.nix
index fdc99fcfaa00..48bb79467cd8 100644
--- a/pkgs/tools/misc/trash-cli/default.nix
+++ b/pkgs/tools/misc/trash-cli/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages }:
+{ lib, fetchFromGitHub, installShellFiles, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
   pname = "trash-cli";
@@ -13,6 +13,11 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [ psutil six ];
 
+  nativeBuildInputs = with python3Packages; [
+    installShellFiles
+    shtab
+  ];
+
   nativeCheckInputs = with python3Packages; [
     mock
     pytestCheckHook
@@ -44,13 +49,10 @@ python3Packages.buildPythonApplication rec {
     runHook postInstallCheck
   '';
   postInstall = ''
-    for bin in trash{,-{empty,list,put,restore}}; do
-      $out/bin/$bin --print-completion bash > $bin
-      install -Dm644 $bin -t $out/share/bash-completion/completions
-      $out/bin/$bin --print-completion zsh > _$bin
-      install -Dm644 _$bin -t $out/share/zsh/site-functions
-      $out/bin/$bin --print-completion tcsh > $bin.csh
-      install -Dm644 $bin.csh -t $out/etc/profile.d
+    for bin in trash-empty trash-list trash-restore trash-put trash; do
+      installShellCompletion --cmd "$bin" \
+        --bash <("$out/bin/$bin" --print-completion bash) \
+        --zsh  <("$out/bin/$bin" --print-completion zsh)
     done
   '';
 
