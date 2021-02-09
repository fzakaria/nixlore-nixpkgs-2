From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-prezto: make zshrc aware of where zsh-prezto is installed
Date: Tue, 09 Feb 2021 01:48:46 +0000
Message-ID: <112448.patch.ae0e86734e9d@nixpkgs.nixlore.dev>
In-Reply-To: <112448@nixpkgs.nixlore.dev>
References: <112448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112448/commits/ae0e86734e9d15b18c3e501b281ecbbf22643c17
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, the bundled zshrc runcom is useless as it assumes that
zsh-prezto is installed in $ZDOTDIR:-$HOME/.zprezto, so it can't find
its entrypoint. Crucially, the home-manager zsh-prezto module uses this
runcom so is broken without this also.
---
 pkgs/shells/zsh/zsh-prezto/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/shells/zsh/zsh-prezto/default.nix b/pkgs/shells/zsh/zsh-prezto/default.nix
index 98cbf2c80f0f..d3e2c6534aa2 100644
--- a/pkgs/shells/zsh/zsh-prezto/default.nix
+++ b/pkgs/shells/zsh/zsh-prezto/default.nix
@@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    # make zshrc aware of where zsh-prezto is installed
+    sed -i -e "s|\''${ZDOTDIR:\-\$HOME}/.zprezto/|$out/share/zsh-prezto/|g" runcoms/zshrc
+  '';
+
   installPhase = ''
     mkdir -p $out/share/zsh-prezto
     cp -R ./ $out/share/zsh-prezto
