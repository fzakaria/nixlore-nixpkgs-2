From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hare: do not set HARECACHE on the setup hook
Date: Thu, 11 Aug 2022 19:15:04 +0000
Message-ID: <186146.patch.a0165ee168c2@nixpkgs.nixlore.dev>
In-Reply-To: <186146@nixpkgs.nixlore.dev>
References: <186146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186146/commits/a0165ee168c2f945b367261164e657b43956c7f2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HARECACHE is an object cache, usually populated to speedup recompilation. It
does not make much sense to include it on a setup hook.
---
 pkgs/development/compilers/hare/hare/setup-hook.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/hare/hare/setup-hook.sh b/pkgs/development/compilers/hare/hare/setup-hook.sh
index 999b91df122f..d2d2c34354d6 100644
--- a/pkgs/development/compilers/hare/hare/setup-hook.sh
+++ b/pkgs/development/compilers/hare/hare/setup-hook.sh
@@ -1,5 +1,3 @@
-export HARECACHE="$NIX_BUILD_TOP/.harecache"
-
 addHarepath () {
     for haredir in third-party stdlib; do
         if [[ -d "$1/src/hare/$haredir" ]]; then
