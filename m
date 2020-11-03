From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/37] Python: get rid of propagation altogether
Date: Tue, 03 Nov 2020 11:05:41 +0000
Message-ID: <102613.patch.911e3fdee03e@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/911e3fdee03ed62bf774a375d9a94a439f396012
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix          | 4 ++--
 pkgs/development/interpreters/python/setup-hook.sh        | 8 ++++++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index b7905880dc33..f9857065c666 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -174,7 +174,7 @@ let
       pythonNamespacesHook
     ] ++ nativeBuildInputs;
 
-    inherit buildInputs;
+    buildInputs = buildInputs ++ requiredPythonModules_;
 
     # TODO: stop propagating Python and its packages?
     # Python applications should not propagate Python with its dependencies.
@@ -185,7 +185,7 @@ let
     # Probably the solution is to keep using propagation in case packages,
     # and convert `buildPythonApplication` to first build the package, and then an environment
     # using `python.buildEnv` https://github.com/NixOS/nixpkgs/pull/16672.
-    propagatedBuildInputs = propagatedDerivationInputs ++ requiredPythonModules_;
+    propagatedBuildInputs = propagatedDerivationInputs;
 
     # requiredPythonModules is also set
     requiredPythonModules = requiredPythonModules_;
diff --git a/pkgs/development/interpreters/python/setup-hook.sh b/pkgs/development/interpreters/python/setup-hook.sh
index 523df5762fad..d5b790e7647f 100644
--- a/pkgs/development/interpreters/python/setup-hook.sh
+++ b/pkgs/development/interpreters/python/setup-hook.sh
@@ -1,5 +1,13 @@
 addPythonPath() {
     addToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@
+    # Include the dependencies in `required-python-modules` as well
+    local prop="$1/nix-support/required-python-modules"
+    if [ -e $prop ]; then
+        local new_path
+        for new_path in $(cat $prop); do
+            addToSearchPathWithCustomDelimiter : PYTHONPATH $new_path/@sitePackages@
+        done
+    fi
 }
 
 toPythonPath() {
