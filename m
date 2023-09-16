From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper.sh, ld-wrapper.sh: unexpand @files
Date: Sat, 16 Sep 2023 15:47:44 +0000
Message-ID: <255496.patch.849378dc87a7@nixpkgs.nixlore.dev>
In-Reply-To: <255496@nixpkgs.nixlore.dev>
References: <255496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255496/commits/849378dc87a72db74b53cb5177617a981f0b58ca
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the initial invocation had an @file
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh | 3 ++-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh       | 3 ++-
 pkgs/build-support/wrapper-common/utils.bash      | 1 +
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index dcbe8a4c2494..d5b16efadebf 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -256,7 +256,8 @@ fi
 PATH="$path_backup"
 # Old bash workaround, see above.
 
-if (( "${NIX_LD_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
+if (( "${NIX_RESPONSE_FILE_EXPANDED:-0}" >= 1
+    || "${NIX_LD_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
     @prog@ @<(printf "%q\n" \
         ${extraBefore+"${extraBefore[@]}"} \
         ${params+"${params[@]}"} \
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 9dcd29c64431..935e59f3cd58 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -245,7 +245,8 @@ if [[ -e @out@/nix-support/cc-wrapper-hook ]]; then
     source @out@/nix-support/cc-wrapper-hook
 fi
 
-if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
+if (( "${NIX_RESPONSE_FILE_EXPANDED:-0}" >= 1
+    || "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
     responseFile=$(mktemp --tmpdir cc-params.XXXXXX)
     trap 'rm -f -- "$responseFile"' EXIT
     printf "%q\n" \
diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index 2faf96df15b4..bfd9d5ab51db 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -123,6 +123,7 @@ expandResponseParams() {
     local arg
     for arg in "$@"; do
         if [[ "$arg" == @* ]]; then
+            export NIX_RESPONSE_FILE_EXPANDED=1
             # phase separation makes this look useless
             # shellcheck disable=SC2157
             if [ -x "@expandResponseParams@" ]; then
