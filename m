From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.basement: mark broken on i686-linux
Date: Mon, 22 May 2023 20:13:05 +0000
Message-ID: <233483.patch.af40c4513069@nixpkgs.nixlore.dev>
In-Reply-To: <233483@nixpkgs.nixlore.dev>
References: <233483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233483/commits/af40c4513069406fe5fd23482e23996c30ea1fcc
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ede7c9cdf947..b535eeaaa588 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -41422,6 +41422,8 @@ self: {
        libraryHaskellDepends = [ base ghc-prim ];
        description = "Foundation scrap box of array & string";
        license = lib.licenses.bsd3;
+       # Broken on i686: https://github.com/haskell-foundation/foundation/issues/565
+       broken = stdenv.hostPlatform.is32bit;
      }) {};
 
   "basement-cd" = callPackage
