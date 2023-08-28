From: =?utf-8?q?Lucas_Brandst=C3=A4tter?= <lucas@brandstaetter.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zinit: Add docs
Date: Mon, 28 Aug 2023 03:35:26 +0000
Message-ID: <251894.patch.3f37852ca2a7@nixpkgs.nixlore.dev>
In-Reply-To: <251894@nixpkgs.nixlore.dev>
References: <251894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251894/commits/3f37852ca2a7205f747d527735249ebecd1ee961
X-GitHub-Login: Roang-zero1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing man pages lead to an error in zinit startup.
---
 pkgs/shells/zsh/zinit/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
index 43fe2dc7d9fdd..a08034a231fb0 100644
--- a/pkgs/shells/zsh/zinit/default.nix
+++ b/pkgs/shells/zsh/zinit/default.nix
@@ -26,13 +26,12 @@ stdenvNoCC.mkDerivation rec {
 
     # Zplugin autocompletion
     installShellCompletion --zsh _zinit
+    installManPage doc/*.1
 
     #TODO:Zplugin-module files
     # find zmodules/ -type d -exec install -dm 755 "{}" "$outdir/{}" \;
     # find zmodules/ -type f -exec install -m 744 "{}" "$outdir/{}" \;
-
   '';
-  #TODO:doc output
 
   meta = with lib; {
     homepage = "https://github.com/zdharma-continuum/zinit";
