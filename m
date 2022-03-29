From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] neovim: revert the linker changes that cause issues on nix
Date: Tue, 29 Mar 2022 00:11:00 +0000
Message-ID: <166162.patch.d3dcc106c82e@nixpkgs.nixlore.dev>
In-Reply-To: <166162@nixpkgs.nixlore.dev>
References: <166162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166162/commits/d3dcc106c82e43268e5e8f6db652e910c46d07ca
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some linker flags have been added to support declarative treesitter grammars but the justification is fuzzy and it breaks several stuff on nix see https://github.com/NixOS/nixpkgs/pull/147658
---
 pkgs/applications/editors/neovim/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 03cc0b35b8d3..86d70acfff3c 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -113,12 +113,6 @@ in
       substituteInPlace src/nvim/CMakeLists.txt --replace "    util" ""
     '';
 
-    # For treesitter plugins, libstdc++.so.6, or equivalent will be needed
-    NIX_LDFLAGS =
-      lib.optionals stdenv.cc.isGNU [ "-lstdc++"]
-      ++ lib.optionals stdenv.cc.isClang [ "-lc++" ];
-
-    # export PATH=$PWD/build/bin:${PATH}
     shellHook=''
       export VIMRUNTIME=$PWD/runtime
     '';
