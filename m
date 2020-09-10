From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlton: use $TMPDIR
Date: Thu, 10 Sep 2020 15:14:00 +0000
Message-ID: <97668.patch.213feab38ab6@nixpkgs.nixlore.dev>
In-Reply-To: <97668@nixpkgs.nixlore.dev>
References: <97668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97668/commits/213feab38ab6d6d0af036705a81c8abf50c7476f
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/from-git-source.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/mlton/from-git-source.nix b/pkgs/development/compilers/mlton/from-git-source.nix
index dc5862e6e3d8..ec0b96bbf23a 100644
--- a/pkgs/development/compilers/mlton/from-git-source.nix
+++ b/pkgs/development/compilers/mlton/from-git-source.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation {
 
   preBuild = ''
     find . -type f | grep -v -e '\.tgz''$' | xargs sed -i "s@/usr/bin/env bash@$(type -p bash)@"
+    sed -i "s|/tmp|$TMPDIR|" bin/regression
 
     makeFlagsArray=(
       MLTON_VERSION="${version} ${rev}"
