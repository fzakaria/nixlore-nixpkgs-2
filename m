From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] scripts/haskell: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:23 +0000
Message-ID: <146601.patch.58df780eacaf@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/58df780eacaf2e0be19214be0425db9515dd03b6
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 maintainers/scripts/haskell/mark-broken.sh                       | 1 +
 maintainers/scripts/haskell/merge-and-open-pr.sh                 | 1 +
 maintainers/scripts/haskell/regenerate-hackage-packages.sh       | 1 +
 .../scripts/haskell/regenerate-transitive-broken-packages.sh     | 1 +
 maintainers/scripts/haskell/update-cabal2nix-unstable.sh         | 1 +
 maintainers/scripts/haskell/update-hackage.sh                    | 1 +
 .../scripts/haskell/upload-nixos-package-list-to-hackage.sh      | 1 +
 7 files changed, 7 insertions(+)

diff --git a/maintainers/scripts/haskell/mark-broken.sh b/maintainers/scripts/haskell/mark-broken.sh
index 31c0c6b15e7c..a1b911014b55 100755
--- a/maintainers/scripts/haskell/mark-broken.sh
+++ b/maintainers/scripts/haskell/mark-broken.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p coreutils git -I nixpkgs=.
+# shellcheck shell=bash
 
 # This script uses the data pulled with
 # maintainers/scripts/haskell/hydra-report.hs get-report to produce a list of
diff --git a/maintainers/scripts/haskell/merge-and-open-pr.sh b/maintainers/scripts/haskell/merge-and-open-pr.sh
index e5f5aa5e2831..9e07a3636f13 100755
--- a/maintainers/scripts/haskell/merge-and-open-pr.sh
+++ b/maintainers/scripts/haskell/merge-and-open-pr.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p git gh -I nixpkgs=.
+# shellcheck shell=bash
 #
 # Script to merge the currently open haskell-updates PR , bump the Stackage
 # version and Hackage versions, and open the next haskell-updates PR.
diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
index 5033072b385d..d7fc8d5ce1f6 100755
--- a/maintainers/scripts/haskell/regenerate-hackage-packages.sh
+++ b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -E 'with import ../../.. {}; mkShell { packages = [ bash coreutils haskellPackages.cabal2nix-unstable.bin git (import ../../../ci {}).fmt.pkg ]; }'
+# shellcheck shell=bash
 
 set -euo pipefail
 
diff --git a/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh b/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
index 1448f3666e1c..61cf5aad2d6f 100755
--- a/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
+++ b/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p coreutils jq -I nixpkgs=.
+# shellcheck shell=bash
 
 set -euo pipefail
 
diff --git a/maintainers/scripts/haskell/update-cabal2nix-unstable.sh b/maintainers/scripts/haskell/update-cabal2nix-unstable.sh
index e3c498e98738..913392069f07 100755
--- a/maintainers/scripts/haskell/update-cabal2nix-unstable.sh
+++ b/maintainers/scripts/haskell/update-cabal2nix-unstable.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -E 'with import ../../.. {}; mkShell { packages = [ bash coreutils curl jq gnused haskellPackages.cabal2nix-unstable.bin nix-prefetch-scripts (import ../../../ci {}).fmt.pkg ]; }'
+# shellcheck shell=bash
 
 # Updates cabal2nix-unstable to the latest master of the nixos/cabal2nix repository.
 # See regenerate-hackage-packages.sh for details on the purpose of this script.
diff --git a/maintainers/scripts/haskell/update-hackage.sh b/maintainers/scripts/haskell/update-hackage.sh
index e6cf7fa2bea7..3692a0017c41 100755
--- a/maintainers/scripts/haskell/update-hackage.sh
+++ b/maintainers/scripts/haskell/update-hackage.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p curl jq git gnused -I nixpkgs=.
+# shellcheck shell=bash
 #
 # SYNOPSIS
 #
diff --git a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
index b53f9ce29374..40c62eedc693 100755
--- a/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
+++ b/maintainers/scripts/haskell/upload-nixos-package-list-to-hackage.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p curl gnused -I nixpkgs=.
+# shellcheck shell=bash
 
 # On Hackage every package description shows a category "Distributions" which
 # lists a "NixOS" version.
