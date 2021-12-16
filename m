From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.shellFor: fix value of NIX_GHC_DOCDIR
Date: Thu, 16 Dec 2021 13:27:20 +0000
Message-ID: <150968.patch.b27b96984557@nixpkgs.nixlore.dev>
In-Reply-To: <150968@nixpkgs.nixlore.dev>
References: <150968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150968/commits/b27b969845576fd27b35463c9aeeec3a918d2a21
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commit it pointed to non-existent directory, now it points to GHC
user manual. What is more important, now $NIX_GHC_DOCDIR/../.. contains
documentation with all dependenices, one subdirectory for dependency.

Closes: #150666
---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index e5fe60a0ae5c..d538fc605656 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -45,7 +45,9 @@ let
                   else "$out/lib/${ghcCommand}-${ghc.version}";
   docDir        = "$out/share/doc/ghc/html";
   packageCfgDir = "${libDir}/package.conf.d";
-  paths         = lib.filter (x: x ? isHaskellLibrary) (lib.closePropagation packages);
+  paths'1         = lib.filter (x: x ? isHaskellLibrary) (lib.closePropagation packages);
+  paths'2 = map (x: x.doc or null) paths'1;
+  paths = lib.filter (x: x != null) (paths'1 ++ paths'2 ++ [ghc.doc]);
   hasLibraries  = lib.any (x: x.isHaskellLibrary) paths;
   # CLang is needed on Darwin for -fllvm to work:
   # https://downloads.haskell.org/~ghc/latest/docs/html/users_guide/codegens.html#llvm-code-generator-fllvm
