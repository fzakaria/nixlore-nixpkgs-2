From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-nix-shell: changed directory layout in order to make installation through ohMyZsh.customPkgs possible
Date: Thu, 23 Feb 2023 10:58:00 +0000
Message-ID: <217826.patch.7592af07df70@nixpkgs.nixlore.dev>
In-Reply-To: <217826@nixpkgs.nixlore.dev>
References: <217826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217826/commits/7592af07df70d85eea678a24b653a7f2eb5d8f2f
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-nix-shell/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-nix-shell/default.nix b/pkgs/shells/zsh/zsh-nix-shell/default.nix
index 88b6b98117e9..a9534feeb8ba 100644
--- a/pkgs/shells/zsh/zsh-nix-shell/default.nix
+++ b/pkgs/shells/zsh/zsh-nix-shell/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, bash }:
 
 # To make use of this derivation, use
-# `programs.zsh.interactiveShellInit = "source ${pkgs.zsh-nix-shell}/share/zsh-nix-shell/nix-shell.plugin.zsh";`
+# `programs.zsh.interactiveShellInit = "source ${pkgs.zsh-nix-shell}/share/zsh/plugins/nix-shell/nix-shell.plugin.zsh";`
 
 stdenv.mkDerivation rec {
   pname = "zsh-nix-shell";
@@ -17,8 +17,15 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   buildInputs = [ bash ];
   installPhase = ''
-    install -D nix-shell.plugin.zsh --target-directory=$out/share/zsh-nix-shell
-    install -D scripts/* --target-directory=$out/share/zsh-nix-shell/scripts
+    install -D nix-shell.plugin.zsh --target-directory=$out/share/zsh/plugins/nix-shell
+    install -D scripts/* --target-directory=$out/share/zsh/plugins/nix-shell/scripts
+
+    #preparing a compatibility warning, and then redirect to a new location. Remove after 23.11 release.
+    mkdir -p $out/share/zsh-nix-shell
+    cat <<EOF > "$out/share/zsh-nix-shell/nix-shell.plugin.zsh"
+    echo "WARN: zsh-nix-shell plugin files were moved to a different directory in order to make plugin installation through ohMyZsh.customPkgs possible. Please use new installation method or change source path to: $out/share/zsh/plugins/nix-shell/nix-shell.plugin.zsh"
+    source $out/share/zsh/plugins/nix-shell/nix-shell.plugin.zsh
+    EOF
   '';
 
   meta = with lib; {
