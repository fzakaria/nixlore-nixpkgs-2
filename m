From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] powerlevel10k: ported to shellPkgs framework
Date: Mon, 25 Jan 2021 12:10:58 +0000
Message-ID: <110762.patch.d16560708de9@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/d16560708de94dcf2f8dafbd85809bb9b6957ba2
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-powerlevel10k/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
index cdda7d81f41d..1f916de67b3b 100644
--- a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
+++ b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, substituteAll, pkgs, bash }:
 
 # To make use of this derivation, use
-# `programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";`
+# `environment.shellPkgs =[pkgs.powerlevel10k];`
 
 let
   # match gitstatus version with given `gitstatus_version`:
@@ -38,11 +38,15 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "promptInit_zsh" ];
+
   installPhase = ''
     install -D powerlevel10k.zsh-theme --target-directory=$out/share/zsh-powerlevel10k
     install -D config/* --target-directory=$out/share/zsh-powerlevel10k/config
     install -D internal/* --target-directory=$out/share/zsh-powerlevel10k/internal
     cp -R gitstatus $out/share/zsh-powerlevel10k/gitstatus
+
+    cp $out/share/zsh-powerlevel10k/powerlevel10k.zsh-theme $promptInit_zsh
   '';
 
   meta = {
