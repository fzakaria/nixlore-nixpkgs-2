From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: install shell completions via helper script
Date: Tue, 23 Aug 2022 16:52:36 +0000
Message-ID: <188055.patch.47cfbde6a9f5@nixpkgs.nixlore.dev>
In-Reply-To: <188055@nixpkgs.nixlore.dev>
References: <188055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188055/commits/47cfbde6a9f5aa3a8a762768fe295bd76f2d80c9
X-GitHub-Login: mweinelt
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
