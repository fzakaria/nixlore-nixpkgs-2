From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] writers: run fixupPhase for darwin bin writers
Date: Fri, 29 Oct 2021 10:36:08 +0000
Message-ID: <143629.patch.b1197ac729ad@nixpkgs.nixlore.dev>
In-Reply-To: <143629@nixpkgs.nixlore.dev>
References: <143629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143629/commits/b1197ac729ad272c7f2c30423cb3057a16bc61c8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mach-o executables we produce in writers are not always fully valid for
some reason. In normal derivation this is fixed in fixupPhase and we can
replicate this behavior here easily.

Resolves #132660.
---
 pkgs/build-support/writers/default.nix | 4 ++++
 pkgs/top-level/release-haskell.nix     | 5 +----
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index 09ee7d738658..216e41f6d7ec 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -78,6 +78,10 @@ rec {
       ${compileScript}
       ${lib.optionalString strip
           "${lib.getBin buildPackages.bintools-unwrapped}/bin/${buildPackages.bintools-unwrapped.targetPrefix}strip -S $out"}
+      # Sometimes binaries produced for darwin (e. g. by GHC) won't be valid
+      # mach-o executables from the get-go, but need to be corrected somehow
+      # which is done by fixupPhase.
+      ${lib.optionalString pkgs.stdenvNoCC.hostPlatform.isDarwin "fixupPhase"}
       ${optionalString (types.path.check nameOrPath) ''
         mv $out tmp
         mkdir -p $out/$(dirname "${nameOrPath}")
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 0cd73d68518a..11dad3dd3a39 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -330,10 +330,7 @@ let
         };
         constituents = accumulateDerivations [
           # haskell specific tests
-          #
-          # TODO: The writers test appears to be failing on darwin for unknown
-          # reasons.  See https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881307871.
-          (lib.recursiveUpdate jobs.tests.haskell { writers.x86_64-darwin = null; })
+          jobs.tests.haskell
           # important top-level packages
           jobs.cabal-install
           jobs.cabal2nix
