From: "LoveIsGrief" <loveisgrief@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sddm: Shell profile file tests in graphical session
Date: Sat, 20 Aug 2022 17:24:12 +0000
Message-ID: <187620.patch.f7a252eaf0ce@nixpkgs.nixlore.dev>
In-Reply-To: <187620@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620/commits/f7a252eaf0cec5cc70897272ce3786ed5647f435
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate tests for shell dot profile files that are supposed
 to be loaded when a graphical session starts.

At the moment only SDDM in conjunction with bash profile files
 are supported. More work is needed in order to generated tests
 for each display manager and every shell supported by
 xsession-wrapper
---
 nixos/lib/testing-python.nix |  1 +
 nixos/tests/sddm.nix         | 94 +++++++++++++++++++++++++++++++++++-
 2 files changed, 94 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 4bb1689ffd78..4d99b69a2206 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -184,6 +184,7 @@ rec {
           then builtins.unsafeGetAttrPos "description" meta
           else builtins.unsafeGetAttrPos "testScript" t)
     , extraPythonPackages ? (_ : [])
+    , ...
     } @ t:
     let
       mkNodes = qemu_pkg:
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index c76a9683e66d..ada081147e50 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -65,5 +65,97 @@ let
       '';
     };
   };
+
+
+  /*
+  Tests using different shell dot profile files
+  to initialize the graphical session
+  key = shell name
+  value = list of profile files
+          these files will be created in user's home directory
+          each will be prefixed with a "."
+  */
+  profileTestConfigs = {
+    bash = [ "bash_profile" "bash_login" "profile" ];
+    #zsh = [ "zprofile" ];
+  };
+
+  profileTestBase = {
+      name = "sddm";
+
+      nodes.machine = { ... }: {
+        # TODO add method to support setting the user's shell
+        imports = [ ./common/user-account.nix ];
+        services.xserver.enable = true;
+        services.xserver.displayManager.sddm.enable = true;
+        services.xserver.displayManager.defaultSession = "none+icewm";
+        services.xserver.windowManager.icewm.enable = true;
+      };
+
+      enableOCR = true;
+
+      topTestScript = ''
+        start_all()
+        machine.wait_for_text("(?i)select your user")
+        machine.screenshot("sddm")
+      '';
+      bottomTestScript = { nodes, profile, ... }: let
+        user = nodes.machine.config.users.users.alice;
+      in ''
+        machine.send_chars("${user.password}\n")
+        machine.wait_for_file("/tmp/hello_from_${profile}")
+        machine.succeed("cat /tmp/hello_from_${profile}")
+      '';
+  };
+
+  /*
+  Make list containing a list of profile tests per shell
+  [
+    # tests for shell A
+    []
+    # tests for shell B
+    []
+    #...
+  */
+  profileTestSets = lib.mapAttrsToList (shell: profile: makeProfileTests shell profile) profileTestConfigs;
+  profileTests = builtins.listToAttrs (lib.flatten profileTestSets);
+
+  /*
+  Makes a list of sets for the shell's profile files
+  The sets are ready to be passed to builtins.listToAttrs
+  */
+  makeProfileTests = shell: profiles:
+    map (profile: {
+      name = makeProfileTestName shell profile;
+      value = makeProfileTest shell profile;
+    }) profiles;
+
+  makeProfileTestName = shell: profile: "sddm-${shell}-${profile}";
+
+  /*
+  Generates a test configuration for `makeTest` function
+  Each one ensures that the shell's profile file has the intended effect
+   when starting the graphical session
+  */
+  makeProfileTest = shell: profile: let
+      profileContent = pkgs.writeText "${profile}" ''
+        echo "Great success!" > /tmp/hello_from_${profile}
+      '';
+      profileTest = {
+        name = makeProfileTestName shell profile;
+
+        # TODO Install shell and set default shell of user
+        testScript = {nodes, ...}: let
+          user = nodes.machine.config.users.users.alice;
+        in
+          profileTestBase.topTestScript + ''
+          # Write profile file
+          machine.copy_from_host("${profileContent}", "${user.home}/.${profile}")
+          '' + profileTestBase.bottomTestScript { inherit nodes profile; };
+      };
+  in
+    lib.recursiveUpdate profileTestBase profileTest;
+
+  allTests = tests // profileTests;
 in
-  lib.mapAttrs (lib.const makeTest) tests
+  lib.mapAttrs (lib.const makeTest) allTests
