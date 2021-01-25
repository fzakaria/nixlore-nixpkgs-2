From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] zsg-bd: adapted to shells-pkgs framework
Date: Mon, 25 Jan 2021 12:10:57 +0000
Message-ID: <110762.patch.eb07a1e13240@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/eb07a1e1324020b457f20b7f2b32314dbc59b968
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-bd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/zsh/zsh-bd/default.nix b/pkgs/shells/zsh/zsh-bd/default.nix
index ebfa55ecd229..1e11c0c329b5 100644
--- a/pkgs/shells/zsh/zsh-bd/default.nix
+++ b/pkgs/shells/zsh/zsh-bd/default.nix
@@ -14,11 +14,14 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   dontBuild = true;
 
+  outputs = [ "out" "interactiveShellInit_zsh" ];
+
   installPhase = ''
     mkdir -p $out/share/zsh-bd
     cp {.,$out/share/zsh-bd}/bd.zsh
     cd $out/share/zsh-bd
     ln -s bd{,.plugin}.zsh
+    cp bd.plugin.zsh $interactiveShellInit_zsh
   '';
 
   meta = {
