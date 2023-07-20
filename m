From: "Bader AlAttar" <68021685+balattar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add pipIsnsatll flags to all pip install invocations in hooks
Date: Thu, 20 Jul 2023 04:01:45 +0000
Message-ID: <244444.patch.8f6c8b932b70@nixpkgs.nixlore.dev>
In-Reply-To: <244444@nixpkgs.nixlore.dev>
References: <244444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244444/commits/8f6c8b932b704fe6a4cbd29f47c090528543434d
X-GitHub-Login: balattar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/pip-build-hook.sh  | 4 +++-
 .../interpreters/python/hooks/setuptools-build-hook.sh        | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
index 745f02e8c9bc..823496da8980 100644
--- a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
@@ -1,6 +1,8 @@
 # Setup hook to use for pip projects
 echo "Sourcing pip-build-hook"
 
+declare -a pipInstallFlags
+
 pipBuildPhase() {
     echo "Executing pipBuildPhase"
     runHook preBuild
@@ -25,7 +27,7 @@ pipShellHook() {
       export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"
       mkdir -p "$tmp_path/@pythonSitePackages@"
       @pythonInterpreter@ -m pip install -e . --prefix "$tmp_path" \
-         --no-build-isolation >&2
+         --no-build-isolation $pipInstallFlags >&2
     fi
 
     runHook postShellHook
diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
index 958a9378ef14..c37b087334e3 100644
--- a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
@@ -1,6 +1,8 @@
 # Setup hook for setuptools.
 echo "Sourcing setuptools-build-hook"
 
+declare -a pipInstallFlags
+
 setuptoolsBuildPhase() {
     echo "Executing setuptoolsBuildPhase"
     local args
@@ -33,7 +35,7 @@ setuptoolsShellHook() {
         export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"
         mkdir -p "$tmp_path/@pythonSitePackages@"
         eval "@pythonInterpreter@ -m pip install -e . --prefix $tmp_path \
-          --no-build-isolation >&2"
+          --no-build-isolation $pipInstallFlags >&2"
 
         # Process pth file installed in tmp path. This allows one to
         # actually import the editable installation. Note site.addsitedir
