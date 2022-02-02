From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] buildFHSUserEnv: mount all share directories from drivers
Date: Wed, 02 Feb 2022 22:26:23 +0000
Message-ID: <157907.patch.0e5f27167c24@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/0e5f27167c24705ad8ecfb25881c5ff03a877a34
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhs-userenv-bubblewrap/default.nix           | 10 ++++++++++
 .../build-support/build-fhs-userenv-bubblewrap/env.nix |  3 +++
 2 files changed, 13 insertions(+)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index 558b9ddead88..e9c3bc75ec4d 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -112,6 +112,8 @@ let
     blacklist=(/nix /dev /proc /etc)
     ro_mounts=()
     symlinks=()
+    graphics_share=()
+
     for i in ${env}/*; do
       path="/''${i##*/}"
       if [[ $path == '/etc' ]]; then
@@ -137,6 +139,13 @@ let
       done
     fi
 
+    declare -a graphics_share
+    for dir in /run/opengl-driver{,-32}/share/*; do
+      if [[ -d "$dir" ]]; then
+        graphics_share+=(--bind "$dir" "/usr/share/$(basename $dir)")
+      fi
+    done
+
     declare -a auto_mounts
     # loop through all directories in the root
     for dir in /*; do
@@ -179,6 +188,7 @@ let
       --remount-ro ${pkgsi686Linux.glibc}/etc \
       ${etcBindFlags}
       "''${ro_mounts[@]}"
+      "''${graphics_share[@]}"
       "''${symlinks[@]}"
       "''${auto_mounts[@]}"
       ${concatStringsSep "\n  " extraBwrapArgs}
diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
index 94b72c2a709d..4f041417a223 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
@@ -222,6 +222,9 @@ in stdenv.mkDerivation {
     ${extraBuildCommands}
     cd $out
     ${if isMultiBuild then extraBuildCommandsMulti else ""}
+
+    # create potential mountpoints, should be union of mesa, nvidia, and intel drivers
+    mkdir -p $out/usr/share/{vulkan,egl,glvnd,drirc.d}
   '';
   preferLocalBuild = true;
   allowSubstitutes = false;
