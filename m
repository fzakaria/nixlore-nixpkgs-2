From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] setup-hooks/strip.sh: use STRIP_FOR_TARGET, not TARGET_STRIP
Date: Fri, 29 Jul 2022 17:51:42 +0000
Message-ID: <183748.patch.17f413f2930f@nixpkgs.nixlore.dev>
In-Reply-To: <183748@nixpkgs.nixlore.dev>
References: <183748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183748/commits/17f413f2930f90d0f5de1121f310693c31a7cd0e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1ac53985 "*-wrapper; Switch from `infixSalt` to `suffixSalt`"
(2020) 'TARGET_' prefix (and infix) is no more. '_FOR_TARGET' suffix
is the only used suffix for target-specific tools and flags.

Use that in stip instead of always-empty variable.
---
 pkgs/build-support/setup-hooks/strip.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index 2d8e66a89fa3..a23b203aff56 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -7,10 +7,10 @@ _doStrip() {
     # to $out anyways---if it does, that's a bigger problem that a lack of
     # stripping will help catch.
     local -ra flags=(dontStripHost dontStripTarget)
-    local -ra stripCmds=(STRIP TARGET_STRIP)
+    local -ra stripCmds=(STRIP STRIP_FOR_TARGET)
 
     # Optimization
-    if [[ "${STRIP-}" == "${TARGET_STRIP-}" ]]; then
+    if [[ "${STRIP-}" == "${STRIP_FOR_TARGET-}" ]]; then
         dontStripTarget+=1
     fi
 
