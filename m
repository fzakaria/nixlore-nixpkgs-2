From: "Alain Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "hare: do not set HARECACHE on the setup hook"
Date: Thu, 18 Aug 2022 14:23:53 +0000
Message-ID: <187291.patch.e6925e5c051c@nixpkgs.nixlore.dev>
In-Reply-To: <187291@nixpkgs.nixlore.dev>
References: <187291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187291/commits/e6925e5c051cd39074289b5576cc3659773e477a
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a0165ee168c2f945b367261164e657b43956c7f2.

This broke the compilation of himitsu, because hare aborts the build
when it can't create it's cache directory.
---
 pkgs/development/compilers/hare/hare/setup-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/hare/hare/setup-hook.sh b/pkgs/development/compilers/hare/hare/setup-hook.sh
index d2d2c34354d6..999b91df122f 100644
--- a/pkgs/development/compilers/hare/hare/setup-hook.sh
+++ b/pkgs/development/compilers/hare/hare/setup-hook.sh
@@ -1,3 +1,5 @@
+export HARECACHE="$NIX_BUILD_TOP/.harecache"
+
 addHarepath () {
     for haredir in third-party stdlib; do
         if [[ -d "$1/src/hare/$haredir" ]]; then
