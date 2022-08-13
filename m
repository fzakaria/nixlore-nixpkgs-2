From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-completions: remove tmuxp completion
Date: Sat, 13 Aug 2022 21:09:24 +0000
Message-ID: <186504.patch.c751554a16dd@nixpkgs.nixlore.dev>
In-Reply-To: <186504@nixpkgs.nixlore.dev>
References: <186504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186504/commits/c751554a16dd0bca40d46561da768c1d94830368
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmuxp now installs the completion so we need to remove this to avoid a
collision.

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/shells/zsh/zsh-completions/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/zsh/zsh-completions/default.nix b/pkgs/shells/zsh/zsh-completions/default.nix
index d5a66e366bd3..a108473d373c 100644
--- a/pkgs/shells/zsh/zsh-completions/default.nix
+++ b/pkgs/shells/zsh/zsh-completions/default.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   installPhase = ''
     install -D --target-directory=$out/share/zsh/site-functions src/*
+
+    # tmuxp install it so avoid collision
+    rm $out/share/zsh/site-functions/_tmuxp
   '';
 
   meta = {
