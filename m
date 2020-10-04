From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskell-language-server: Improve docs and add comment
Date: Sun, 04 Oct 2020 00:27:10 +0000
Message-ID: <99519.patch.c3e175983bcc@nixpkgs.nixlore.dev>
In-Reply-To: <99519@nixpkgs.nixlore.dev>
References: <99519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99519/commits/c3e175983bcc160d4b7c0ced4b1feabb839a2e93
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md                | 7 ++++---
 .../tools/haskell/haskell-language-server/withWrapper.nix  | 7 +++++++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index c625afd8ee03..c2838c733c72 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -370,20 +370,21 @@ Hls needs to be compiled with the ghc version of the project you use it on.
 
 `pkgs.haskell-language-server` provides `haskell-language-server-wrapper`,
 `haskell-language-server`, `haskell-language-server-x.x` and
-`haskell-language-server-x.x.x` binaries, where x.x.x is the ghc version for
+`haskell-language-server-x.x.x` binaries, where `x.x.x` is the ghc version for
 which it is compiled.  By default it includes binaries for all ghc versions
 that are provided in the binary caches. You can override that list with e.g.
 
 ```nix
 pkgs.haskell-language-server.override { supportedGhcVersions = [ "884" "901" ]; }
 ```
+
 When you run `haskell-language-server-wrapper` it will detect the ghc version
 used by the project you are working on (by asking e.g. cabal or stack) and pick
 the appropriate above mentioned binary from your path.
 
-Be careful when installing hls globally and using pinned nixpkgs for a Haskell
+Be careful when installing hls globally and using a pinned nixpkgs for a Haskell
 project in a nix-shell. If the nixpkgs versions deviate to much (e.g. use
-different `glibc` versions) hls might fail. It is recommend to then install hls
+different `glibc` versions) hls might fail. It is recommended to then install hls
 in the nix-shell from the nixpkgs version pinned in there.
 
 If you know, that you only use one ghc version, e.g. in a project specific
diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index d7c0c74ea682..09cb60901e43 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -1,5 +1,12 @@
 { lib, supportedGhcVersions ? [ "865" "884" "8102" ], stdenv, haskellPackages
 , haskell }:
+#
+# The recommended way to override this package is
+#
+# pkgs.haskell-language-server.override { supportedGhcVersions = [ "901" ]; }
+#
+# for example. Read more about this in the haskell-language-server section of the nixpkgs manual.
+#
 let
   inherit (lib) concatStringsSep concatMapStringsSep take splitString;
   getPackages = version: haskell.packages."ghc${version}";
