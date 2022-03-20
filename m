From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] maintainers/haskell/update-stackage.sh: make shellcheck happy
Date: Sun, 20 Mar 2022 10:16:53 +0000
Message-ID: <164955.patch.cd0ddefb4382@nixpkgs.nixlore.dev>
In-Reply-To: <164955@nixpkgs.nixlore.dev>
References: <164955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164955/commits/cd0ddefb4382e26c8f8f7bd0acd2c18b2fae94c3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Annotate shell type
* Make trap expansion safer
---
 maintainers/scripts/haskell/update-stackage.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/haskell/update-stackage.sh b/maintainers/scripts/haskell/update-stackage.sh
index c5f9f19c6fd0..0c41b4eec58e 100755
--- a/maintainers/scripts/haskell/update-stackage.sh
+++ b/maintainers/scripts/haskell/update-stackage.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p nix curl jq nix-prefetch-github git gnused gnugrep -I nixpkgs=.
+# shellcheck shell=bash
 
 set -eu -o pipefail
 
@@ -13,11 +14,10 @@ toLower() {
 }
 
 tmpfile=$(mktemp "update-stackage.XXXXXXX")
-# shellcheck disable=SC2064
 
 stackage_config="pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml"
 
-trap "rm ${tmpfile} ${tmpfile}.new" 0
+trap 'rm "${tmpfile}" "${tmpfile}.new"' 0
 touch "$tmpfile" "$tmpfile.new" # Creating files here so that trap creates no errors.
 
 curl -L -s "https://stackage.org/$(toLower "$SOLVER")/cabal.config" >"$tmpfile"
