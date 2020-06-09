From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] zsh-bd: Can be used with shellFiles
Date: Tue, 09 Jun 2020 16:17:29 +0000
Message-ID: <89943.patch.7265f6f7bedb@nixpkgs.nixlore.dev>
In-Reply-To: <89943@nixpkgs.nixlore.dev>
References: <89943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89943/commits/7265f6f7bedb24cb4a47e2012b0cfae45383527a
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-bd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/zsh/zsh-bd/default.nix b/pkgs/shells/zsh/zsh-bd/default.nix
index b5b66af6ca38..87d8e8095fe5 100644
--- a/pkgs/shells/zsh/zsh-bd/default.nix
+++ b/pkgs/shells/zsh/zsh-bd/default.nix
@@ -13,11 +13,14 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
+  outputs = ["out" "zsh_interactiveShellInit"];
+
   installPhase = ''
     mkdir -p $out/share/zsh-bd
     cp {.,$out/share/zsh-bd}/bd.zsh
     cd $out/share/zsh-bd
     ln -s bd{,.plugin}.zsh
+    cp bd.zsh $zsh_interactiveShellInit
   '';
 
   meta = {
