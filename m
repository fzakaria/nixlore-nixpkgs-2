From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lisp-modules: fix the builders under structuredAttrs
Date: Sun, 13 Dec 2026 20:11:05 +0000
Message-ID: <601991.patch.2d4b035046eb@nixpkgs.nixlore.dev>
In-Reply-To: <601991@nixpkgs.nixlore.dev>
References: <601991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601991/commits/2d4b035046eb9c286adc2ce752f431768212846c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/nix-cl.nix    | 3 ++-
 pkgs/development/lisp-modules/packages.nix  | 3 ++-
 pkgs/development/lisp-modules/setup-hook.sh | 4 +++-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index 9e26c871a6ac..b9c11d731fe2 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -227,7 +227,8 @@ let
 
             export CL_SOURCE_REGISTRY=$CL_SOURCE_REGISTRY:$src//
             export ASDF_OUTPUT_TRANSLATIONS="$src:$(pwd):${storeDir}:${storeDir}"
-            ${pkg}/bin/${program} ${toString flags} < $buildScript
+            # builder.lisp reads the systems to build from the environment
+            systems="''${systems[*]}" ${pkg}/bin/${program} ${toString flags} < $buildScript
 
             runHook postBuild
           '';
diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index ec911d0913ed..fb88f1f996ea 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -41,7 +41,8 @@ let
           mkdir __fasls
           export ASDF_OUTPUT_TRANSLATIONS="$(pwd):$(pwd)/__fasls:${storeDir}:${storeDir}"
           export CL_SOURCE_REGISTRY=$CL_SOURCE_REGISTRY:$(pwd)//
-          ${o.pkg}/bin/${o.program} ${toString (o.flags or [ ])} < ${o.buildScript}
+          # builder.lisp reads the systems to build from the environment
+          systems="''${systems[*]}" ${o.pkg}/bin/${o.program} ${toString (o.flags or [ ])} < ${o.buildScript}
 
           runHook postBuild
         '';
diff --git a/pkgs/development/lisp-modules/setup-hook.sh b/pkgs/development/lisp-modules/setup-hook.sh
index 6beb96231b21..5e7d8f3095cc 100644
--- a/pkgs/development/lisp-modules/setup-hook.sh
+++ b/pkgs/development/lisp-modules/setup-hook.sh
@@ -2,7 +2,9 @@
 
 buildAsdfPath () {
     declare -A seen=()
-    for dep in $propagatedBuildInputs; do
+    local -a deps=()
+    concatTo deps propagatedBuildInputs
+    for dep in "${deps[@]}"; do
         _addToAsdfPath $dep
     done
 }
