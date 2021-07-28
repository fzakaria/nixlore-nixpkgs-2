From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mix: add build mix and mix-release configure-hook
Date: Wed, 28 Jul 2021 04:37:46 +0000
Message-ID: <131769.patch.66a063d4ab80@nixpkgs.nixlore.dev>
In-Reply-To: <131769@nixpkgs.nixlore.dev>
References: <131769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131769/commits/66a063d4ab80e33c48d3003c53866d1e1a123240
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix    |  9 +++++++++
 .../beam-modules/mix-configure-hook.sh         | 18 ++++++++++++++++++
 pkgs/development/beam-modules/mix-release.nix  | 15 +--------------
 3 files changed, 28 insertions(+), 14 deletions(-)
 create mode 100755 pkgs/development/beam-modules/mix-configure-hook.sh

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 728d249c97d8..6b6ef7ce3501 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -42,6 +42,14 @@ let
     nativeBuildInputs = nativeBuildInputs ++ [ elixir hex ];
     propagatedBuildInputs = propagatedBuildInputs ++ beamDeps;
 
+    configurePhase = attrs.configurePhase or ''
+      runHook preConfigure
+
+      ${./mix-configure-hook.sh}
+
+      runHook postConfigure
+    '';
+
     buildPhase = attrs.buildPhase or ''
       runHook preBuild
       export HEX_HOME="$TEMPDIR/hex"
@@ -83,3 +91,4 @@ let
   });
 in
 fix pkg
+
diff --git a/pkgs/development/beam-modules/mix-configure-hook.sh b/pkgs/development/beam-modules/mix-configure-hook.sh
new file mode 100755
index 000000000000..f8b4f3d159fe
--- /dev/null
+++ b/pkgs/development/beam-modules/mix-configure-hook.sh
@@ -0,0 +1,18 @@
+# shellcheck shell=bash
+# this hook will symlink all dependencies found in ERL_LIBS
+# since Elixir 1.12.2 elixir does not look into ERL_LIBS for
+# elixir depencencies anymore, so those have to be symlinked to the _build directory
+mkdir -p _build/"$MIX_ENV"/lib
+while read -r -d ':' lib; do
+    for dir in "$lib"/*; do
+    # Strip version number for directory name if it exists, so naming of
+    # all libs matches what mix's expectation.
+    dest=$(basename "$dir" | cut -d '-' -f1)
+    build_dir="_build/$MIX_ENV/lib/$dest"
+    ((MIX_DEBUG == 1)) && echo "Linking $dir to $build_dir"
+    # Symlink libs to _build so that mix can find them when compiling.
+    # This is what allows mix to compile the package without searching
+    # for dependencies over the network.
+    ln -s "$dir" "$build_dir"
+    done
+done <<< "$ERL_LIBS:"
diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index d9eea7c3b6f3..c65e497f4d75 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -58,20 +58,7 @@ stdenv.mkDerivation (overridable // {
   configurePhase = attrs.configurePhase or ''
     runHook preConfigure
 
-    mkdir -p _build/$MIX_ENV/lib
-    while read -d ':' lib; do
-      for dir in $lib/*; do
-        # Strip version number for directory name if it exists, so naming of
-        # all libs matches what mix's expectation.
-        dest=$(basename $dir | cut -d '-' -f1)
-        echo "Linking $dir to _build/$MIX_ENV/lib/$dest"
-        # Symlink libs to _build so that mix can find them when compiling.
-        # This is what allows mix to compile the package without searching
-        # for dependencies over the network.
-        ln -s $dir _build/$MIX_ENV/lib/$dest
-      done
-    done <<< "$ERL_LIBS:"
-
+    ${./mix-configure-hook.sh}
     # this is needed for projects that have a specific compile step
     # the dependency needs to be compiled in order for the task
     # to be available
