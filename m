From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/59] haskell.compiler.ghc921: update comments for darwin
Date: Mon, 20 Sep 2021 00:50:25 +0000
Message-ID: <138596.patch.de37be329955@nixpkgs.nixlore.dev>
In-Reply-To: <138596@nixpkgs.nixlore.dev>
References: <138596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138596/commits/de37be3299551380774054e4092d99c99a2038ec
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.2.1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.2.1.nix b/pkgs/development/compilers/ghc/9.2.1.nix
index c8eb517e9973..cffd91d695da 100644
--- a/pkgs/development/compilers/ghc/9.2.1.nix
+++ b/pkgs/development/compilers/ghc/9.2.1.nix
@@ -145,6 +145,8 @@ stdenv.mkDerivation (rec {
   };
 
   patches = [
+    # picked from release branch, remove with the next release candidate,
+    # see https://gitlab.haskell.org/ghc/ghc/-/issues/19950#note_373726
     (fetchpatch {
       name = "fix-darwin-link-failure.patch";
       url = "https://gitlab.haskell.org/ghc/ghc/-/commit/77456387025ca74299ecc70621cbdb62b1b6ffc9.patch";
@@ -317,8 +319,6 @@ stdenv.mkDerivation (rec {
 
     # integer-simple builds are broken when GHC links against musl.
     # See https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743.
-    # Linker failure on macOS:
-    # https://gitlab.haskell.org/ghc/ghc/-/issues/19950#note_373726
     broken = enableIntegerSimple && hostPlatform.isMusl;
   };
 
