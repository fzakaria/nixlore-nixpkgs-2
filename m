From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python: extend audit tmpdir for direct_url.json files
Date: Wed, 17 May 2023 12:19:35 +0000
Message-ID: <232414.patch.6a4bec7fd151@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414/commits/6a4bec7fd15126f75cb76b84447bab396ebe0622
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sure the problem we're fixing gets fixed.
---
 .../python/hooks/pip-install-hook.sh            | 17 +++++++++++++++++
 .../python-modules/bootstrapped-pip/default.nix |  3 ++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
index f6fae14aa8d3..3cfa06e1f253 100644
--- a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
@@ -20,3 +20,20 @@ if [ -z "${dontUsePipInstall-}" ] && [ -z "${installPhase-}" ]; then
     echo "Using pipInstallPhase"
     installPhase=pipInstallPhase
 fi
+
+
+pipAuditTmpdir() {
+    local dir="$out/@pythonSitePackages@"
+
+    echo "checking for references to $TMPDIR/ in $dir..."
+
+    # OK if no files are found, or they don't have forbidden references
+    if grep "$TMPDIR/" "$dir"/*/direct_url.json; then
+        echo "direct_url.json contains a forbidden reference to $TMPDIR/"
+        exit 1
+    fi
+}
+
+if [[ -z "${noAuditTmpdir-}" ]]; then
+    fixupOutputHooks+=(pipAuditTmpdir)
+fi
diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
index a83cfc02849d..f1ae9d74eb23 100644
--- a/pkgs/development/python-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/python-modules/bootstrapped-pip/default.nix
@@ -56,7 +56,8 @@ stdenv.mkDerivation rec {
     echo "Building pip wheel..."
     pushd pip
     rm pyproject.toml
-    ${python.pythonForBuild.interpreter} -m pip install --no-build-isolation --no-index --prefix=$out  --ignore-installed --no-dependencies --no-cache .
+    ${python.pythonForBuild.interpreter} -m pip wheel --wheel-dir dist --no-build-isolation --no-index --no-dependencies --no-cache .
+    ${python.pythonForBuild.interpreter} -m pip install pip --find-links dist --no-build-isolation --no-index --prefix=$out --ignore-installed --no-dependencies --no-cache
     popd
   '';
 
