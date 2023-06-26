From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmuxp: fix shell completion generation
Date: Mon, 26 Jun 2023 13:37:12 +0000
Message-ID: <239934.patch.e92742f264bd@nixpkgs.nixlore.dev>
In-Reply-To: <239934@nixpkgs.nixlore.dev>
References: <239934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239934/commits/e92742f264bdfaaa7e39ce7c251d1887aeac6e3c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmuxp 1.17+ uses shtab to generate the shell completion. This commit
adapts the code to properly generate the shell completion module.

A side effect of use of shtab is that fish is not supported so it has
been removed from postInstall.

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit 8d956d0881ec74cdc1adc308382d7e576c478619)
---
 pkgs/tools/misc/tmuxp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/tmuxp/default.nix b/pkgs/tools/misc/tmuxp/default.nix
index a7d4176e5861..ef265f7a425c 100644
--- a/pkgs/tools/misc/tmuxp/default.nix
+++ b/pkgs/tools/misc/tmuxp/default.nix
@@ -20,6 +20,7 @@ pypkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [
     pypkgs.poetry-core
+    pypkgs.shtab
     installShellFiles
   ];
 
@@ -32,9 +33,8 @@ pypkgs.buildPythonApplication rec {
 
   postInstall = ''
     installShellCompletion --cmd tmuxp \
-      --bash <(_TMUXP_COMPLETE=bash_source $out/bin/tmuxp) \
-      --fish <(_TMUXP_COMPLETE=fish_source $out/bin/tmuxp) \
-      --zsh <(_TMUXP_COMPLETE=zsh_source $out/bin/tmuxp)
+      --bash <(shtab --shell=bash -u tmuxp.cli.create_parser) \
+      --zsh <(shtab --shell=zsh -u tmuxp.cli.create_parser)
   '';
 
   meta = with lib; {
