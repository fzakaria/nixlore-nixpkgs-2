From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/nix-daemon: rename substituters related options
Date: Fri, 31 Dec 2021 15:26:43 +0000
Message-ID: <152950.patch.04e8c22a9a77@nixpkgs.nixlore.dev>
In-Reply-To: <152950@nixpkgs.nixlore.dev>
References: <152950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152950/commits/04e8c22a9a777b106ff2f83274a4ae0ae2df4f42
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match new naming of latest nix releases and replace "binary cache" name
with "substituter".
---
 nixos/modules/services/misc/nix-daemon.nix    | 54 ++++++++++---------
 nixos/tests/containers-imperative.nix         |  2 +-
 nixos/tests/hibernate.nix                     |  2 +-
 nixos/tests/hydra/common.nix                  |  2 +-
 nixos/tests/installer.nix                     |  2 +-
 nixos/tests/iscsi-multipath-root.nix          |  4 +-
 nixos/tests/iscsi-root.nix                    |  2 +-
 nixos/tests/nixops/default.nix                |  2 +-
 .../nixops/legacy/base-configuration.nix      |  2 +-
 nixos/tests/os-prober.nix                     |  2 +-
 .../trivial-builders/test/references.nix      |  2 +-
 11 files changed, 39 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 869feb05eb7b..65e6f8599a1f 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -38,15 +38,15 @@ let
         # your NixOS configuration, typically
         # /etc/nixos/configuration.nix.  Do not edit it!
         build-users-group = nixbld
-        max-jobs = ${toString (cfg.maxJobs)}
-        cores = ${toString (cfg.buildCores)}
-        sandbox = ${if (builtins.isBool cfg.useSandbox) then boolToString cfg.useSandbox else cfg.useSandbox}
+        max-jobs = ${toString cfg.maxJobs}
+        cores = ${toString cfg.buildCores}
+        sandbox = ${if builtins.isBool cfg.useSandbox then boolToString cfg.useSandbox else cfg.useSandbox}
         extra-sandbox-paths = ${toString cfg.sandboxPaths}
-        substituters = ${toString cfg.binaryCaches}
-        trusted-substituters = ${toString cfg.trustedBinaryCaches}
-        trusted-public-keys = ${toString cfg.binaryCachePublicKeys}
+        substituters = ${toString cfg.substituters}
+        trusted-substituters = ${toString cfg.trustedSubstituters}
+        trusted-public-keys = ${toString cfg.trustedPublicKeys}
         auto-optimise-store = ${boolToString cfg.autoOptimiseStore}
-        require-sigs = ${boolToString cfg.requireSignedBinaryCaches}
+        require-sigs = ${boolToString cfg.requireSignedSubstituters}
         trusted-users = ${toString cfg.trustedUsers}
         allowed-users = ${toString cfg.allowedUsers}
         ${optionalString (!cfg.distributedBuilds) ''
@@ -72,10 +72,14 @@ in
 
 {
   imports = [
-    (mkRenamedOptionModule [ "nix" "useChroot" ] [ "nix" "useSandbox" ])
+    (mkRemovedOptionModule [ "nix" "daemonNiceLevel" ] "Consider nix.daemonCPUSchedPolicy instead.")
+    (mkRenamedOptionModule [ "nix" "binaryCachePublicKeys" ] [ "nix" "trustedPublicKeys" ])
+    (mkRenamedOptionModule [ "nix" "binaryCaches" ] [ "nix" "substituters" ])
     (mkRenamedOptionModule [ "nix" "chrootDirs" ] [ "nix" "sandboxPaths" ])
     (mkRenamedOptionModule [ "nix" "daemonIONiceLevel" ] [ "nix" "daemonIOSchedPriority" ])
-    (mkRemovedOptionModule [ "nix" "daemonNiceLevel" ] "Consider nix.daemonCPUSchedPolicy instead.")
+    (mkRenamedOptionModule [ "nix" "requireSignedBinaryCaches" ] [ "nix" "requireSignedSubstituters" ])
+    (mkRenamedOptionModule [ "nix" "trustedBinaryCaches" ] [ "nix" "trustedSubstituters" ])
+    (mkRenamedOptionModule [ "nix" "useChroot" ] [ "nix" "useSandbox" ])
   ];
 
   ###### interface
@@ -391,10 +395,10 @@ in
         '';
       };
 
-      binaryCaches = mkOption {
+      substituters = mkOption {
         type = types.listOf types.str;
         description = ''
-          List of binary cache URLs used to obtain pre-built binaries
+          List of substituter URLs used to obtain pre-built binaries
           of Nix packages.
 
           By default https://cache.nixos.org/ is added,
@@ -402,37 +406,37 @@ in
         '';
       };
 
-      trustedBinaryCaches = mkOption {
+      trustedSubstituters = mkOption {
         type = types.listOf types.str;
         default = [ ];
         example = [ "https://hydra.nixos.org/" ];
         description = ''
-          List of binary cache URLs that non-root users can use (in
+          List of substituter URLs that non-root users can use (in
           addition to those specified using
-          <option>nix.binaryCaches</option>) by passing
-          <literal>--option binary-caches</literal> to Nix commands.
+          <option>nix.substituters</option>) by passing
+          <literal>--option substituters</literal> to Nix commands.
         '';
       };
 
-      requireSignedBinaryCaches = mkOption {
+      requireSignedSubstituters = mkOption {
         type = types.bool;
         default = true;
         description = ''
-          If enabled (the default), Nix will only download binaries from binary caches if
+          If enabled (the default), Nix will only download binaries from substituters if
           they are cryptographically signed with any of the keys listed in
-          <option>nix.binaryCachePublicKeys</option>. If disabled, signatures are neither
+          <option>nix.trustedPublicKeys</option>. If disabled, signatures are neither
           required nor checked, so it's strongly recommended that you use only
           trustworthy caches and https to prevent man-in-the-middle attacks.
         '';
       };
 
-      binaryCachePublicKeys = mkOption {
+      trustedPublicKeys = mkOption {
         type = types.listOf types.str;
         example = [ "hydra.nixos.org-1:CNHJZBh9K4tP3EKF6FkkgeVYsS3ohTl+oS0Qa8bezVs=" ];
         description = ''
-          List of public keys used to sign binary caches. If
-          <option>nix.requireSignedBinaryCaches</option> is enabled,
-          then Nix will use a binary from a binary cache if and only
+          List of public keys used to sign substituters. If
+          <option>nix.requireSignedSubstituters</option> is enabled,
+          then Nix will use a binary from a substituter if and only
           if it is signed by <emphasis>any</emphasis> of the keys
           listed here. By default, only the key for
           <uri>cache.nixos.org</uri> is included.
@@ -446,7 +450,7 @@ in
         description = ''
           A list of names of users that have additional rights when
           connecting to the Nix daemon, such as the ability to specify
-          additional binary caches, or to import unsigned NARs. You
+          additional substituters, or to import unsigned NARs. You
           can also specify groups by prefixing them with
           <literal>@</literal>; for instance,
           <literal>@wheel</literal> means all users in the wheel
@@ -561,8 +565,8 @@ in
 
   config = mkIf cfg.enable {
 
-    nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
-    nix.binaryCaches = [ "https://cache.nixos.org/" ];
+    nix.trustedPublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
+    nix.substituters = [ "https://cache.nixos.org/" ];
 
     environment.systemPackages =
       [ nix
diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index a126a5480c03..b5674fe5e8c4 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -11,7 +11,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       # XXX: Sandbox setup fails while trying to hardlink files from the host's
       #      store file system into the prepared chroot directory.
       nix.useSandbox = false;
-      nix.binaryCaches = []; # don't try to access cache.nixos.org
+      nix.substituters = lib.mkForce []; # don't try to access cache.nixos.org
 
       virtualisation.writableStore = true;
       # Make sure we always have all the required dependencies for creating a
diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index 4f05b99a5a11..f1c0e4a31c5c 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -45,7 +45,7 @@ in makeTest {
         ../modules/profiles/base.nix
       ];
 
-      nix.binaryCaches = mkForce [ ];
+      nix.substituters = mkForce [ ];
       nix.extraOptions = ''
         hashed-mirrors =
         connect-timeout = 1
diff --git a/nixos/tests/hydra/common.nix b/nixos/tests/hydra/common.nix
index 1a3a4d8fb3d4..08ccb1edef56 100644
--- a/nixos/tests/hydra/common.nix
+++ b/nixos/tests/hydra/common.nix
@@ -42,7 +42,7 @@
         hostName = "localhost";
         systems = [ system ];
       }];
-      binaryCaches = [];
+      substituters = [];
     };
   };
 }
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index bc41b6efc2e7..ef743b76d3b2 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -334,7 +334,7 @@ let
             (pkgs.grub2_efi.override { inherit zfsSupport; })
           ]);
 
-          nix.binaryCaches = mkForce [ ];
+          nix.substituters = mkForce [ ];
           nix.extraOptions = ''
             hashed-mirrors =
             connect-timeout = 1
diff --git a/nixos/tests/iscsi-multipath-root.nix b/nixos/tests/iscsi-multipath-root.nix
index a26fea503b62..c62b54ef597d 100644
--- a/nixos/tests/iscsi-multipath-root.nix
+++ b/nixos/tests/iscsi-multipath-root.nix
@@ -111,7 +111,7 @@ import ./make-test-python.nix (
 
         environment.etc."initiator-root-disk-closure".source = nodes.initiatorRootDisk.config.system.build.toplevel;
 
-        nix.binaryCaches = lib.mkForce [ ];
+        nix.substituters = lib.mkForce [ ];
         nix.extraOptions = ''
           hashed-mirrors =
           connect-timeout = 1
@@ -263,5 +263,3 @@ import ./make-test-python.nix (
     '';
   }
 )
-
-
diff --git a/nixos/tests/iscsi-root.nix b/nixos/tests/iscsi-root.nix
index bda51d2c2e42..2b3537570088 100644
--- a/nixos/tests/iscsi-root.nix
+++ b/nixos/tests/iscsi-root.nix
@@ -95,7 +95,7 @@ import ./make-test-python.nix (
 
             system.extraDependencies = [ nodes.initiatorRootDisk.config.system.build.toplevel ];
 
-            nix.binaryCaches = lib.mkForce [];
+            nix.substituters = lib.mkForce [];
             nix.extraOptions = ''
               hashed-mirrors =
               connect-timeout = 1
diff --git a/nixos/tests/nixops/default.nix b/nixos/tests/nixops/default.nix
index ec3d028aabae..173e81d6e481 100644
--- a/nixos/tests/nixops/default.nix
+++ b/nixos/tests/nixops/default.nix
@@ -23,7 +23,7 @@ let
       deployer = { config, lib, nodes, pkgs, ... }: {
         imports = [ ../../modules/installer/cd-dvd/channel.nix ];
         environment.systemPackages = [ nixopsPkg ];
-        nix.binaryCaches = lib.mkForce [ ];
+        nix.substituters = lib.mkForce [ ];
         users.users.person.isNormalUser = true;
         virtualisation.writableStore = true;
         virtualisation.additionalPaths = [
diff --git a/nixos/tests/nixops/legacy/base-configuration.nix b/nixos/tests/nixops/legacy/base-configuration.nix
index dba960f595c2..02ac278c6dc9 100644
--- a/nixos/tests/nixops/legacy/base-configuration.nix
+++ b/nixos/tests/nixops/legacy/base-configuration.nix
@@ -16,7 +16,7 @@ in
     (modulesPath + "/testing/test-instrumentation.nix")
   ];
   virtualisation.writableStore = true;
-  nix.binaryCaches = lib.mkForce [ ];
+  nix.substituters = lib.mkForce [ ];
   virtualisation.graphics = false;
   documentation.enable = false;
   services.qemuGuest.enable = true;
diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index c1e29b0f68b4..0c670fd3b648 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -43,7 +43,7 @@ let
       # vda is a filesystem without partition table
       forceInstall = true;
     };
-    nix.binaryCaches = lib.mkForce [ ];
+    nix.substituters = lib.mkForce [ ];
     nix.extraOptions = ''
       hashed-mirrors =
       connect-timeout = 1
diff --git a/pkgs/build-support/trivial-builders/test/references.nix b/pkgs/build-support/trivial-builders/test/references.nix
index a2bee51b13e7..b701d2cb09a8 100644
--- a/pkgs/build-support/trivial-builders/test/references.nix
+++ b/pkgs/build-support/trivial-builders/test/references.nix
@@ -28,7 +28,7 @@ nixosTest {
     virtualisation.writableStore = true;
 
     # Test runs without network, so we don't substitute and prepare our deps
-    nix.binaryCaches = lib.mkForce [];
+    nix.substituters = lib.mkForce [];
     environment.etc."pre-built-paths".source = writeText "pre-built-paths" (
       builtins.toJSON [hello figlet stdenvNoCC]
     );
