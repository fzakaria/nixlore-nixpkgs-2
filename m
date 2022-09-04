From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wip
Date: Sun, 04 Sep 2022 11:48:47 +0000
Message-ID: <189714.patch.de42eae441c3@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714/commits/de42eae441c3ad0c0cdcb40079e38f0479d46bbe
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pytest-check-hook.sh            | 1 +
 .../interpreters/python/hooks/python-catch-conflicts-hook.sh  | 2 +-
 .../python/hooks/python-recompile-bytecode-hook.sh            | 4 +++-
 .../interpreters/python/hooks/python-relax-deps-hook.sh       | 2 +-
 4 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 0f708f888292..2ca3deb13e38 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -72,3 +72,4 @@ if [ -z "${dontUsePytestCheck-}" ] && [ -z "${installCheckPhase-}" ]; then
         fi
     fi
 fi
+
diff --git a/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook.sh b/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook.sh
index 374a2eddb407..67d572bb4669 100644
--- a/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook.sh
@@ -6,5 +6,5 @@ pythonCatchConflictsPhase() {
 }
 
 if [ -z "${dontUsePythonCatchConflicts-}" ]; then
-    preDistPhases+=" pythonCatchConflictsPhase"
+    addPhase "preDistPhases pythonCatchConflictsPhase"
 fi
diff --git a/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh b/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
index 649d0c17ea0c..f33d2239c7e5 100644
--- a/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
@@ -20,5 +20,7 @@ pythonRecompileBytecodePhase () {
 }
 
 if [ -z "${dontUsePythonRecompileBytecode-}" ]; then
-    postPhases+=" pythonRecompileBytecodePhase"
+    addPhase "postPhases" "pythonRecompileBytecodePhase"
 fi
+
+
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
index 82231ee3adc6..e4ed61270392 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
@@ -83,4 +83,4 @@ pythonRelaxDepsHook() {
     popd
 }
 
-postBuild+=" pythonRelaxDepsHook"
+addPhase "buildPhase" "pythonRelaxDepsHook"
