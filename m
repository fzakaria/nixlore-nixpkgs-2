From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] autoPatchelfHook: replace old hook with the rewrite
Date: Wed, 08 Dec 2021 22:09:45 +0000
Message-ID: <149731.patch.c76f36f6a6ef@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/c76f36f6a6ef5d315f219a5bac0e1c7c4aab857d
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/auto-patchelf-py.sh           |  2 +-
 pkgs/top-level/all-packages.nix               | 21 +++++++------------
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
index c18cd5d703e3..b05a4831388c 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf-py.sh
@@ -51,7 +51,7 @@ autoPatchelf() {
     done
 
     local runtimeDependenciesArray=($runtimeDependencies)
-    @pythonInterpreter@ @py_script@                                     \
+    @pythonInterpreter@ @autoPatchelfScript@                            \
         ${norecurse:+--no-recurse}                                      \
         ${autoPatchelfIgnoreMissingDeps:+--ignore-missing}              \
         --paths "$@"                                                    \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7727bf2891f..cb40ff308f3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -143,19 +143,14 @@ with pkgs;
 
   autorestic = callPackage ../tools/backup/autorestic { };
 
-  #autoPatchelfHook = makeSetupHook
-  #  { name = "auto-patchelf-hook"; deps = [ bintools ]; }
-  #  ../build-support/setup-hooks/auto-patchelf.sh;
-
-  autoPatchelfHook = makeSetupHook
-    { name = "auto-patchelf-py-hook";
-      deps = [ bintools ];
-      substitutions = {
-        pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
-        py_script = ../build-support/setup-hooks/auto-patchelf.py;
-      };
-    }
-    ../build-support/setup-hooks/auto-patchelf-py.sh;
+  autoPatchelfHook = makeSetupHook {
+    name = "auto-patchelf-hook";
+    deps = [ bintools ];
+    substitutions = {
+      pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
+      autoPatchelfScript = ../build-support/setup-hooks/auto-patchelf.py;
+    };
+  } ../build-support/setup-hooks/auto-patchelf-py.sh;
 
   appimageTools = callPackage ../build-support/appimage {
     buildFHSUserEnv = buildFHSUserEnvBubblewrap;
