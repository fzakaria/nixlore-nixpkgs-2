From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] python3.pkgs.pypaInstallHook: init
Date: Tue, 01 Aug 2023 09:30:29 +0000
Message-ID: <246528.patch.ae1029ed2e66@nixpkgs.nixlore.dev>
In-Reply-To: <246528@nixpkgs.nixlore.dev>
References: <246528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246528/commits/ae1029ed2e662b9b8d9a13d7c6057832d75aa535
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     |  9 +++++++++
 .../python/hooks/pypa-install-hook.sh         | 19 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/pypa-install-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index bd29d493ebb8..0453f527eea6 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -81,6 +81,15 @@ in {
       };
     } ./pip-install-hook.sh) {};
 
+  pypaInstallHook = callPackage ({ makePythonHook, installer }:
+    makePythonHook {
+      name = "pypa-install-hook";
+      propagatedBuildInputs = [ installer ];
+      substitutions = {
+        inherit pythonInterpreter pythonSitePackages;
+      };
+    } ./pypa-install-hook.sh) {};
+
   pytestCheckHook = callPackage ({ makePythonHook, pytest }:
     makePythonHook {
       name = "pytest-check-hook";
diff --git a/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh b/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
new file mode 100644
index 000000000000..bb0cc3ca08d3
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
@@ -0,0 +1,19 @@
+# Setup hook for PyPA installer.
+echo "Sourcing pypa-install-hook"
+
+pypaInstallPhase() {
+    echo "Executing pypaInstallPhase"
+    runHook preInstall
+
+    @pythonInterpreter@ -m installer --prefix "$out" dist/*.whl
+
+    export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
+
+    runHook postInstall
+    echo "Finished executing pypaInstallPhase"
+}
+
+if [ -z "${dontUsePypaInstall-}" ] && [ -z "${installPhase-}" ]; then
+    echo "Using pypaInstallPhase"
+    installPhase=pypaInstallPhase
+fi
