From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: fix opt-in parallel build_ext builds for setuptools
Date: Tue, 03 May 2022 18:31:54 +0000
Message-ID: <171430.patch.7a5b4d965bc3@nixpkgs.nixlore.dev>
In-Reply-To: <171430@nixpkgs.nixlore.dev>
References: <171430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171430/commits/7a5b4d965bc33af7763aea96bbbe8273c9483bd2
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 52248e44662 ("python: enable opt-in parallel build_ext builds
for setuptools", 2022-04-22), merged in #169761, broke building of
xpra package. The error message is:

    error: option --with-vsock--parallel not recognized

We fix the problem by adding a space.
---
 .../interpreters/python/hooks/setuptools-build-hook.sh          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
index 89a95e982197..c3a4ee7c1a67 100644
--- a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
@@ -12,7 +12,7 @@ setuptoolsBuildPhase() {
         args+="$setupPyGlobalFlags"
     fi
     if [ -n "$enableParallelBuilding" ]; then
-        setupPyBuildFlags+="--parallel $NIX_BUILD_CORES"
+        setupPyBuildFlags+=" --parallel $NIX_BUILD_CORES"
     fi
     if [ -n "$setupPyBuildFlags" ]; then
         args+="build_ext $setupPyBuildFlags"
