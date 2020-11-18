From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourceInputCompletionHook: init
Date: Wed, 18 Nov 2020 23:30:39 +0000
Message-ID: <104225.patch.409a3b39e94e@nixpkgs.nixlore.dev>
In-Reply-To: <104225@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225/commits/409a3b39e94e907aa19413d4499a587058dda5ee
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sourceInputCompletionHook/default.nix     |  8 ++++
 .../source-input-completion-hook.sh           | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/shells/hooks/sourceInputCompletionHook/default.nix
 create mode 100644 pkgs/shells/hooks/sourceInputCompletionHook/source-input-completion-hook.sh

diff --git a/pkgs/shells/hooks/sourceInputCompletionHook/default.nix b/pkgs/shells/hooks/sourceInputCompletionHook/default.nix
new file mode 100644
index 000000000000..c21c752ad9d9
--- /dev/null
+++ b/pkgs/shells/hooks/sourceInputCompletionHook/default.nix
@@ -0,0 +1,8 @@
+{ makeSetupHook, findutils, substituteAll }:
+
+# See the header comment in ./source-input-completion-hook.sh for example usage.
+makeSetupHook { name = "source-input-completion-hook"; } (
+  substituteAll {
+    src = ./source-input-completion-hook.sh;
+    inherit findutils;
+  })
diff --git a/pkgs/shells/hooks/sourceInputCompletionHook/source-input-completion-hook.sh b/pkgs/shells/hooks/sourceInputCompletionHook/source-input-completion-hook.sh
new file mode 100644
index 000000000000..d8672f86594b
--- /dev/null
+++ b/pkgs/shells/hooks/sourceInputCompletionHook/source-input-completion-hook.sh
@@ -0,0 +1,40 @@
+
+# This function is meant to inspect the inputs to a derivation and source the shell completion.
+# This is intended to be only used with nix-shell to provide a better user experience, and is not
+# intended to be used within nixpkgs as shell completion is only useful in an interactive shell.
+sourceInputCompletion() {
+    local completionPath=
+
+    case $(basename $SHELL) in
+        bash)
+            completionPath=share/bash-completion/completions/
+            ;;
+        fish)
+            completionPath=share/fish/vendor_completions.d/
+            ;;
+        zsh)
+            completionPath=share/zsh/site-functions/
+            ;;
+        *)
+            echo "$(basename $SHELL) is not supported for shell completion. Skipping."
+            exit 0
+    esac
+
+    declare -A inputsSourced
+    for input in $nativeBuildInputs $buildInputs $propagatedNativeBuildInputs $propagatedBuildInputs; do
+        local completionDir=$input/$completionPath
+        if [ -d $completionDir ]; then
+            for script in $(@findutils@/bin/find $completionDir -type f); do
+                . $script
+                # grab derivation pname. E.g. /nix/store/...-kubectl-1.19.4 -> kubectl
+                inputsSourced[$(echo $input | sed -e 's/[^-]*-//' | sed -e 's/-.*$//')]=1
+            done
+        fi
+    done
+
+    echo "Completions added for: ${!inputsSourced[@]}"
+}
+
+if [ -z "$dontUseSourceInputCompletion" ]; then
+  sourceInputCompletion
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ae76b9242d3..333029ea62f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -161,6 +161,8 @@ in
     deps = [ innoextract file-rename ]; }
     ../build-support/setup-hooks/gog-unpack.sh;
 
+  sourceInputCompletionHook = callPackage ../shells/hooks/sourceInputCompletionHook { };
+
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
   # TODO: eventually migrate everything to buildFHSUserEnvBubblewrap
