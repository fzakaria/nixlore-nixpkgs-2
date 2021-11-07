From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] yarnSetupHook: init
Date: Sun, 07 Nov 2021 19:58:11 +0000
Message-ID: <145004.patch.b32e99c6298f@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004/commits/b32e99c6298f344b23e2935cc3bcdb782cf78558
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/yarn-setup-hook/default.nix          | 15 ++++++++
 .../node/yarn-setup-hook/yarn-setup-hook.sh   | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/build-support/node/yarn-setup-hook/default.nix
 create mode 100644 pkgs/build-support/node/yarn-setup-hook/yarn-setup-hook.sh

diff --git a/pkgs/build-support/node/yarn-setup-hook/default.nix b/pkgs/build-support/node/yarn-setup-hook/default.nix
new file mode 100644
index 000000000000..f0090fa5f6cb
--- /dev/null
+++ b/pkgs/build-support/node/yarn-setup-hook/default.nix
@@ -0,0 +1,15 @@
+{ makeSetupHook, yarn, nodejs, fixup_yarn_lock }:
+
+(makeSetupHook {
+  name = "yarn-setup-hook.sh";
+  deps = [ yarn nodejs fixup_yarn_lock ];
+} ./yarn-setup-hook.sh) // {
+  defaultYarnFlags = [
+    "--offline"
+    "--frozen-lockfile"
+    "--ignore-engines"
+    "--ignore-scripts"
+    "--no-progress"
+    "--non-interactive"
+  ];
+}
diff --git a/pkgs/build-support/node/yarn-setup-hook/yarn-setup-hook.sh b/pkgs/build-support/node/yarn-setup-hook/yarn-setup-hook.sh
new file mode 100644
index 000000000000..abcd69dcfef0
--- /dev/null
+++ b/pkgs/build-support/node/yarn-setup-hook/yarn-setup-hook.sh
@@ -0,0 +1,35 @@
+yarnSetupPostPatchHook() {
+  echo "Executing yarnSetupPostPatchHook"
+
+  if ! [ -e "$NIX_BUILD_TOP/$sourceRoot/$yarnRoot/yarn.lock" ]; then
+    echo "\"$NIX_BUILD_TOP/$sourceRoot/$yarnRoot/yarn.lock\" does not exist, exiting"
+    exit 1
+  fi
+
+  if [ -e "$offlineCache/yarn.lock" ]; then
+    echo "Validating consistency between $NIX_BUILD_TOP/$sourceRoot/$yarnRoot/yarn.lock and $offlineCache/yarn.lock"
+    if ! cmp -s "$NIX_BUILD_TOP/$sourceRoot/$yarnRoot/yarn.lock" "$offlineCache/yarn.lock"; then
+      echo "yarn.lock changed, you need to update the fetchYarnDeps hash"
+      exit 1
+    fi
+  fi
+
+  (
+    cd "$NIX_BUILD_TOP/$sourceRoot/$yarnRoot"
+    (
+      export HOME=$(mktemp -d)
+      set -x
+
+      yarn config --offline set yarn-offline-mirror $offlineCache
+
+      # Do not look up in the registry, but in the offline cache.
+      fixup_yarn_lock yarn.lock
+
+      yarn install $yarnFlags
+    )
+
+    patchShebangs node_modules
+  )
+}
+
+postPatchHooks+=(yarnSetupPostPatchHook)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb255be8b71f..7ec07a486557 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -487,6 +487,8 @@ with pkgs;
     prefetch-yarn-deps
     fetchYarnDeps;
 
+  yarnSetupHook = callPackage ../build-support/node/yarn-setup-hook { };
+
   find-cursor = callPackage ../tools/X11/find-cursor { };
 
   flare-floss = callPackage ../tools/security/flare-floss { };
