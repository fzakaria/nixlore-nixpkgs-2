From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python.pipInstallHook: support wheelName
Date: Wed, 17 May 2023 12:19:36 +0000
Message-ID: <232414.patch.0c2bbc42ba6a@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414/commits/0c2bbc42ba6a8bcaada6d238fcb5d78e8704fc6b
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As seen in https://github.com/NixOS/nixpkgs/pull/232414#pullrequestreview-1535468883, some packages get built to a different name than nixpkgs' standard pname.

Those packages can now use `wheelPname` to get built.

Added to Twisted, just to test it out.
---
 .../interpreters/python/hooks/pip-install-hook.sh          | 7 ++++++-
 pkgs/development/python-modules/twisted/default.nix        | 3 ++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
index 3cfa06e1f253..5491e804b543 100644
--- a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
@@ -9,8 +9,13 @@ pipInstallPhase() {
 
     mkdir -p "$out/@pythonSitePackages@"
     export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
+    local _wheelPname="${wheelPname-$pname}"
 
-    @pythonInterpreter@ -m pip install $pname --find-links dist --no-index --no-warn-script-location --prefix="$out" --no-cache $pipInstallFlags
+    if ! @pythonInterpreter@ -m pip install "${_wheelPname}" --find-links dist --no-index --no-warn-script-location --prefix="$out" --no-cache $pipInstallFlags; then
+        echo "Pip install failed, probably because no wheel was found. Change pname or add wheelPname."
+        echo "Current value: $_wheelPname. Available wheels: $(ls dist)"
+        exit 1
+    fi
 
     runHook postInstall
     echo "Finished executing pipInstallPhase"
diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 0731822c3bc6..a15ecd21f104 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -48,11 +48,12 @@ buildPythonPackage rec {
   pname = "twisted";
   version = "22.10.0";
   format = "setuptools";
+  wheelPname = "Twisted";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
-    pname = "Twisted";
+    pname = wheelPname;
     inherit version;
     extension = "tar.gz";
     hash = "sha256-Mqy9QKlPX0bntCwQm/riswIlCUVWF4Oot6BZBI8tTTE=";
