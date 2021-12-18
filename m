From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipBuildHook: prepare for building in-place
Date: Sat, 18 Dec 2021 13:50:31 +0000
Message-ID: <151190.patch.7b34c674e72d@nixpkgs.nixlore.dev>
In-Reply-To: <151190@nixpkgs.nixlore.dev>
References: <151190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151190/commits/7b34c674e72d4b21018b5e545b050f3e48de2761
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pip for a while copied the source files to a temporary directory and
built there. It won't do that anymore in the future. Enable the feature
to test for issues. In the future we need to revert this commit.

DEPRECATION: A future pip version will change local packages to be built
in-place without first copying to a temporary directory. We recommend
you use --use-feature=in-tree-build to test your packages with this new
behavior before it becomes the default.
pip 21.3 will remove support for this functionality. You can find
discussion regarding this at https://github.com/pypa/pip/issues/7555.
---
 pkgs/development/interpreters/python/hooks/pip-build-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
index 745f02e8c9bc..6ba264418d27 100644
--- a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
@@ -7,7 +7,7 @@ pipBuildPhase() {
 
     mkdir -p dist
     echo "Creating a wheel..."
-    @pythonInterpreter@ -m pip wheel --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .
+    @pythonInterpreter@ -m pip wheel --use-feature=in-tree-build --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .
     echo "Finished creating a wheel..."
 
     runHook postBuild
