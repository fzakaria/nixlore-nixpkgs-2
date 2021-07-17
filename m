From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/61] release-haskell: disable aarch64 builds from staticHaskellPackages
Date: Sat, 17 Jul 2021 05:30:16 +0000
Message-ID: <130424.patch.cae27cfeb470@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424/commits/cae27cfeb470fa84b1ca90d92127b1ffaf60a47c
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These aarch64 builds appear to be timing out.
---
 pkgs/top-level/release-haskell.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 2c1d9ec37b56..4d048b315358 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -321,13 +321,24 @@ let
           ];
         };
         constituents = [
+          # aarch64-linux
+          #
+          # TODO: Times out on Hydra
+          # jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.hello.aarch64-linux
+          # jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.lens.aarch64-linux
+          # jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.random.aarch64-linux
+
+          # x86_64-darwin
+          #
           # TODO: reenable darwin builds if static libiconv works
+          # jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.hello.x86_64-darwin
+          # jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.lens.x86_64-darwin
+          # jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.random.x86_64-darwin
+
+          # x86_64-linux
           jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.hello.x86_64-linux
-          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.hello.aarch64-linux
           jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.lens.x86_64-linux
-          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.lens.aarch64-linux
           jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.random.x86_64-linux
-          jobs.pkgsStatic.haskell.packages.integer-simple.ghc8104.random.aarch64-linux
         ];
       };
     }
