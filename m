From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python: Init maturinWheelHook
Date: Tue, 05 Jan 2021 03:12:36 +0000
Message-ID: <108447.patch.46841e259706@nixpkgs.nixlore.dev>
In-Reply-To: <108447@nixpkgs.nixlore.dev>
References: <108447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108447/commits/46841e259706e9c39f64068e8f6bc72595f3b8a1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix      |  9 +++++++++
 .../python/hooks/maturin-unpack-hook.sh        | 18 ++++++++++++++++++
 .../python/mk-python-derivation.nix            |  3 +++
 pkgs/top-level/python-packages.nix             |  1 +
 4 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/maturin-unpack-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 1a64c79232bc..9cd70c969f07 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -37,6 +37,15 @@ in rec {
       deps = [ ];
     } ./egg-unpack-hook.sh) {};
 
+  maturinWheelHook = callPackage ({ }:
+    makeSetupHook {
+      name = "maturin-unpack-hook";
+      deps = [ ];
+      substitutions = {
+        inherit pythonInterpreter;
+      };
+    } ./maturin-unpack-hook.sh) {};
+
   flitBuildHook = callPackage ({ flit }:
     makeSetupHook {
       name = "flit-build-hook";
diff --git a/pkgs/development/interpreters/python/hooks/maturin-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/maturin-unpack-hook.sh
new file mode 100644
index 000000000000..0db10f936fba
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/maturin-unpack-hook.sh
@@ -0,0 +1,18 @@
+# Setup hook to use in case a maturin generated wheel should be unpacked
+echo "Sourcing maturin setup hook"
+
+wheelUnpackPhase(){
+    echo "Executing maturinWheelUnpackPhase"
+    runHook preUnpack
+
+    mkdir -p dist
+    cp "$src"/*.whl dist
+
+#     runHook postUnpack # Calls find...?
+    echo "Finished executing maturinWheelUnpackPhase"
+}
+
+if [ -z "${dontMaturinWheelUnpackPhase-}" ] && [ -z "${unpackPhase-}" ]; then
+    echo "Using maturinWheelUnpackPhase"
+    unpackPhase=maturinWheelUnpackPhase
+fi
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 670c870f1077..527d10a2ced6 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -12,6 +12,7 @@
 , update-python-libraries
 , setuptools
 , flitBuildHook
+, maturinWheelHook
 , pipBuildHook
 , pipInstallHook
 , pythonCatchConflictsHook
@@ -125,6 +126,8 @@ let
       setuptoolsBuildHook
     ] ++ lib.optionals (format == "flit") [
       flitBuildHook
+    ] ++ lib.optionals (format == "maturin") [
+      maturinWheelHook
     ] ++ lib.optionals (format == "pyproject") [
       pipBuildHook
     ] ++ lib.optionals (format == "wheel") [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a3577020af7..af406ee87f0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -109,6 +109,7 @@ in {
     eggBuildHook
     eggInstallHook
     flitBuildHook
+    maturinWheelHook
     pipBuildHook
     pipInstallHook
     pytestCheckHook
