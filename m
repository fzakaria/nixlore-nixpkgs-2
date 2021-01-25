From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] fzf-zsh: adapted to shell-pkgs framework
Date: Mon, 25 Jan 2021 12:10:56 +0000
Message-ID: <110762.patch.d0bacbb9597a@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/d0bacbb9597ae01f048ddff5bc7e6518fcd209bd
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/fzf-zsh/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/zsh/fzf-zsh/default.nix b/pkgs/shells/zsh/fzf-zsh/default.nix
index aa5af013e43e..b04ab7faa5de 100644
--- a/pkgs/shells/zsh/fzf-zsh/default.nix
+++ b/pkgs/shells/zsh/fzf-zsh/default.nix
@@ -24,8 +24,11 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
+  outputs = [ "out" "interactiveShellInit_zsh"];
+
   installPhase = ''
     install -Dm0644 fzf-zsh.plugin.zsh $out/share/zsh/plugins/fzf-zsh/fzf-zsh.plugin.zsh
+    install -Dm0644 fzf-zsh.plugin.zsh $interactiveShellInit_zsh
   '';
 
   meta = with lib; {
