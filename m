From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] WIP nixpkgs-basic-release-checks: try with --store
Date: Thu, 11 Nov 2021 15:11:10 +0000
Message-ID: <145501.patch.32be79079580@nixpkgs.nixlore.dev>
In-Reply-To: <145501@nixpkgs.nixlore.dev>
References: <145501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145501/commits/32be79079580b84bffcee7073d72881af1a65bb2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/spacegun/node-packages.nix     |  6 +-----
 .../python-modules/panel/node/node-packages.nix       |  6 +-----
 pkgs/tools/misc/fx_cast/node-packages.nix             |  6 +-----
 pkgs/top-level/nixpkgs-basic-release-checks.nix       | 11 +++++------
 4 files changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
index 9203d8f60c5e..725d6bd7d526 100644
--- a/pkgs/applications/networking/cluster/spacegun/node-packages.nix
+++ b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
@@ -10895,11 +10895,7 @@ in
   nodeDependencies = nodeEnv.buildNodeDependencies (lib.overrideExisting args {
     src = stdenv.mkDerivation {
       name = args.name + "-package-json";
-      src = nix-gitignore.gitignoreSourcePure [
-        "*"
-        "!package.json"
-        "!package-lock.json"
-      ] args.src;
+      src = args.src;
       dontBuild = true;
       installPhase = "mkdir -p $out; cp -r ./* $out;";
     };
diff --git a/pkgs/development/python-modules/panel/node/node-packages.nix b/pkgs/development/python-modules/panel/node/node-packages.nix
index 78c7c4ac37d1..a825e4975bef 100644
--- a/pkgs/development/python-modules/panel/node/node-packages.nix
+++ b/pkgs/development/python-modules/panel/node/node-packages.nix
@@ -550,11 +550,7 @@ in
   nodeDependencies = nodeEnv.buildNodeDependencies (lib.overrideExisting args {
     src = stdenv.mkDerivation {
       name = args.name + "-package-json";
-      src = nix-gitignore.gitignoreSourcePure [
-        "*"
-        "!package.json"
-        "!package-lock.json"
-      ] args.src;
+      src = args.src;
       dontBuild = true;
       installPhase = "mkdir -p $out; cp -r ./* $out;";
     };
diff --git a/pkgs/tools/misc/fx_cast/node-packages.nix b/pkgs/tools/misc/fx_cast/node-packages.nix
index c724f5605741..7b95a57fa28b 100644
--- a/pkgs/tools/misc/fx_cast/node-packages.nix
+++ b/pkgs/tools/misc/fx_cast/node-packages.nix
@@ -1694,11 +1694,7 @@ in
   nodeDependencies = nodeEnv.buildNodeDependencies (lib.overrideExisting args {
     src = stdenv.mkDerivation {
       name = args.name + "-package-json";
-      src = nix-gitignore.gitignoreSourcePure [
-        "*"
-        "!package.json"
-        "!package-lock.json"
-      ] args.src;
+      src = args.src;
       dontBuild = true;
       installPhase = "mkdir -p $out; cp -r ./* $out;";
     };
diff --git a/pkgs/top-level/nixpkgs-basic-release-checks.nix b/pkgs/top-level/nixpkgs-basic-release-checks.nix
index 350dd273fe2e..6c9963f64f48 100644
--- a/pkgs/top-level/nixpkgs-basic-release-checks.nix
+++ b/pkgs/top-level/nixpkgs-basic-release-checks.nix
@@ -3,11 +3,10 @@
 pkgs.runCommand "nixpkgs-release-checks" { src = nixpkgs; buildInputs = [nix]; } ''
     set -o pipefail
 
-    export NIX_STORE_DIR=$TMPDIR/store
-    export NIX_STATE_DIR=$TMPDIR/state
     export NIX_PATH=nixpkgs=$TMPDIR/barf.nix
-    opts=(--option build-users-group "")
-    nix-store --init
+    opts=(--option build-users-group "" --store $TMPDIR/store --readonly-mode)
+    # ???: Does not support the opts
+    # nix-store --init "''${opts[@]}"
 
     echo 'abort "Illegal use of <nixpkgs> in Nixpkgs."' > $TMPDIR/barf.nix
 
@@ -22,8 +21,8 @@ pkgs.runCommand "nixpkgs-release-checks" { src = nixpkgs; buildInputs = [nix]; }
     # Make sure that derivation paths do not depend on the Nixpkgs path.
     mkdir $TMPDIR/foo
     ln -s $(readlink -f $src) $TMPDIR/foo/bar
-    p1=$(nix-instantiate $src --dry-run -A firefox --show-trace)
-    p2=$(nix-instantiate $TMPDIR/foo/bar --dry-run -A firefox --show-trace)
+    p1=$(nix-instantiate "''${opts[@]}" $src --dry-run -A firefox --show-trace)
+    p2=$(nix-instantiate "''${opts[@]}" $TMPDIR/foo/bar --dry-run -A firefox --show-trace)
     if [ "$p1" != "$p2" ]; then
         echo "Nixpkgs evaluation depends on Nixpkgs path ($p1 vs $p2)!"
         exit 1
