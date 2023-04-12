From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "doc/default.nix: make the manual build on more than one core"
Date: Wed, 12 Apr 2023 17:27:34 +0000
Message-ID: <225921.patch.3578edc8773a@nixpkgs.nixlore.dev>
In-Reply-To: <225921@nixpkgs.nixlore.dev>
References: <225921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225921/commits/3578edc8773a4b4f5ac6aa13a90b9490cf151d27
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 94f1d7b0a2052b676e1f03e3a023e9c43fa766fb.
---
 doc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index f100d2015113..ac405c379038 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -16,8 +16,6 @@ in pkgs.stdenv.mkDerivation {
 
   src = pkgs.nix-gitignore.gitignoreSource [] ./.;
 
-  enableParallelBuilding = true;
-
   postPatch = ''
     ln -s ${doc-support} ./doc-support/result
   '';
