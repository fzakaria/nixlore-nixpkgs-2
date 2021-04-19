From: =?utf-8?q?Andreas_K=C3=A4llberg?= <anka.213@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koka: Only build the executable
Date: Mon, 19 Apr 2021 10:48:42 +0000
Message-ID: <119857.patch.57fcc58d516a@nixpkgs.nixlore.dev>
In-Reply-To: <119857@nixpkgs.nixlore.dev>
References: <119857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119857/commits/57fcc58d516a6780932cfdfa870991198cc24ad1
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like for most other haskell programs,
we only want the binary, not the haskell libraries and ghc.

This reduces the closure size and avoids "conflicting packages" on macos
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 984a5919cbb9..bddf5336cf0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10911,7 +10911,7 @@ in
 
   knightos-z80e = callPackage ../development/tools/knightos/z80e { };
 
-  koka = haskellPackages.callPackage ../development/compilers/koka { };
+  koka = haskell.lib.justStaticExecutables (haskellPackages.callPackage ../development/compilers/koka { });
 
   kotlin = callPackage ../development/compilers/kotlin { };
 
