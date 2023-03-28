From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs/top-level: pass system to the pure entrypoint
Date: Tue, 28 Mar 2023 10:16:33 +0000
Message-ID: <223545.patch.22ed7505fe16@nixpkgs.nixlore.dev>
In-Reply-To: <223545@nixpkgs.nixlore.dev>
References: <223545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223545/commits/22ed7505fe1615a6e992f3a41f36f2448c6f6f72
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it easier to switch between the impure and pure versions by
providing the same interface. There was great work done to
present a more sophisticated `localSystem` but this is still the
exception. The common case is to pass the system tuple argument (see
flakes).
---
 pkgs/top-level/default.nix | 21 +++++++++++++++++----
 pkgs/top-level/impure.nix  | 24 ++++++------------------
 2 files changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index b32aabc3a1fd..ae82711ce1cd 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -16,10 +16,19 @@
    evaluation is taking place, and the configuration from environment variables
    or dot-files. */
 
-{ # The system packages will be built on. See the manual for the
+{ # Represents the system on which to build nixpkgs as a string. Eg:
+  # "x86_64-linux". For more sophisticated scenarios, use localSystem and
+  # crossSystem.
+  system ? null
+
+, # The system packages will be built on. See the manual for the
   # subtle division of labor between these two `*System`s and the three
   # `*Platform`s.
-  localSystem
+  #
+  # We put legacy `system` into `localSystem`, if `localSystem` was not passed.
+  # If neither is passed, assume we are building packages on the current
+  # (build, in GNU Autotools parlance) platform.
+  localSystem ? { inherit system; }
 
 , # The system packages will ultimately be run on.
   crossSystem ? localSystem
@@ -42,8 +51,12 @@
   ...
 } @ args:
 
-let # Rename the function arguments
-  config0 = config;
+# Check that either system or localSystem was passed
+assert localSystem.system != null;
+
+let
+  # Rename the function arguments
+  localSystem0 = localSystem;
   crossSystem0 = crossSystem;
 
 in let
diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index 4d847e280f4b..45088ae94427 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -11,15 +11,10 @@ let
 
 in
 
-{ # We put legacy `system` into `localSystem`, if `localSystem` was not passed.
-  # If neither is passed, assume we are building packages on the current
-  # (build, in GNU Autotools parlance) platform.
-  localSystem ? { system = args.system or builtins.currentSystem; }
-
-# These are needed only because nix's `--arg` command-line logic doesn't work
-# with unnamed parameters allowed by ...
-, system ? localSystem.system
-, crossSystem ? localSystem
+{ # Represents the system on which to build nixpkgs as a string. Eg:
+  # "x86_64-linux". For more sophisticated scenarios, take a look at
+  # localSystem and crossSystem in ./pkgs/top-level/default.nix
+  system ? builtins.currentSystem
 
 , # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
   # $HOME/.config/nixpkgs/config.nix.
@@ -74,16 +69,9 @@ in
         else overlays homeOverlaysDir
       else []
 
-, crossOverlays ? []
-
 , ...
 } @ args:
 
-# If `localSystem` was explicitly passed, legacy `system` should
-# not be passed, and vice-versa.
-assert args ? localSystem -> !(args ? system);
-assert args ? system -> !(args ? localSystem);
-
-import ./. (builtins.removeAttrs args [ "system" ] // {
-  inherit config overlays localSystem;
+import ./. (args // {
+  inherit config overlays system;
 })
