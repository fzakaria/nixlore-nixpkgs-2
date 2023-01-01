From: "LoveIsGrief" <loveisgrief@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/mkDerivation include dot folders in globs
Date: Sun, 01 Jan 2023 15:21:02 +0000
Message-ID: <208639.patch.cddcbfd92429@nixpkgs.nixlore.dev>
In-Reply-To: <208639@nixpkgs.nixlore.dev>
References: <208639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208639/commits/cddcbfd9242978c33f1acfcdf475d32dbefd731c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #208615

unpackFile copies folders into the working directory and the second part of unpackPhase
 then checks whether anything was indeed copied.
It does so by using `for i in *` (a glob).
By default globs in bash do not include items with names that start with a dot ("hidden files").

However, sometimes derivation sources maybe in "hidden" folders and when they are, nix-build fails.

Bash allows their inclusion with the dotglob shell option, which is what this commit does.
---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index b1b982ecdffc..326f9bb6deb5 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -10,7 +10,7 @@ if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 4 ]]; then
     exit 1
 fi
 
-shopt -s inherit_errexit
+shopt -s inherit_errexit dotglob
 
 if (( "${NIX_DEBUG:-0}" >= 6 )); then
     set -x
