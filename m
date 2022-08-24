From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] borgbackup: install shell completions via helper script
Date: Wed, 24 Aug 2022 20:30:31 +0000
Message-ID: <188219.patch.4f9602ee9a8b@nixpkgs.nixlore.dev>
In-Reply-To: <188219@nixpkgs.nixlore.dev>
References: <188219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188219/commits/4f9602ee9a8b71a7d7927da4aee5c89303782e2d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces the amount of custom scripting in postInstall in favor of
well-tested helper function that provides a concise abstraction.
---
 pkgs/tools/backup/borgbackup/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index bce54c747d71..785252a762e9 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -8,6 +8,7 @@
 , openssl
 , python3
 , zstd
+, installShellFiles
 , nixosTests
 }:
 
@@ -30,9 +31,13 @@ python3.pkgs.buildPythonApplication rec {
   nativeBuildInputs = with python3.pkgs; [
     cython
     setuptools-scm
-    # For building documentation:
+
+    # docs
     sphinx
     guzzle_sphinx_theme
+
+    # shell completions
+    installShellFiles
   ];
 
   buildInputs = [
@@ -70,14 +75,10 @@ python3.pkgs.buildPythonApplication rec {
     mkdir -p $out/share/man
     cp -R docs/_build/man $out/share/man/man1
 
-    mkdir -p $out/share/bash-completion/completions
-    cp scripts/shell_completions/bash/borg $out/share/bash-completion/completions/
-
-    mkdir -p $out/share/fish/vendor_completions.d
-    cp scripts/shell_completions/fish/borg.fish $out/share/fish/vendor_completions.d/
-
-    mkdir -p $out/share/zsh/site-functions
-    cp scripts/shell_completions/zsh/_borg $out/share/zsh/site-functions/
+    installShellCompletion --cmd borg \
+      --bash scripts/shell_completions/bash/borg \
+      --fish scripts/shell_completions/fish/borg.fish \
+      --zsh scripts/shell_completions/zsh/_borg
   '';
 
   checkInputs = with python3.pkgs; [
