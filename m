From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.gi-xlib: use xorg.* packages directly instead of xlibsWrapper indirection
Date: Tue, 06 Dec 2022 08:51:34 +0000
Message-ID: <204751.patch.4b4bb8e51a6a@nixpkgs.nixlore.dev>
In-Reply-To: <204751@nixpkgs.nixlore.dev>
References: <204751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204751/commits/4b4bb8e51a6a22fad8ed63ab169cbbc7777723bd
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validated as no material change in `out` output with `diffoscope`.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b32900944af0..d80876642342 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -113359,7 +113359,7 @@ self: {
   "gi-xlib" = callPackage
     ({ mkDerivation, base, bytestring, Cabal, containers, haskell-gi
      , haskell-gi-base, haskell-gi-overloading, text, transformers
-     , xlibsWrapper
+     , pkg-config, xorg
      }:
      mkDerivation {
        pname = "gi-xlib";
@@ -113370,10 +113370,10 @@ self: {
          base bytestring containers haskell-gi haskell-gi-base
          haskell-gi-overloading text transformers
        ];
-       libraryPkgconfigDepends = [ xlibsWrapper ];
+       libraryPkgconfigDepends = [ pkg-config xorg.libX11 ];
        description = "xlib bindings";
        license = lib.licenses.lgpl21Only;
-     }) {inherit (pkgs) xlibsWrapper;};
+     }) { inherit (pkgs) pkg-config xorg; };
 
   "giak" = callPackage
     ({ mkDerivation, async, base, bytestring, Cabal, containers
