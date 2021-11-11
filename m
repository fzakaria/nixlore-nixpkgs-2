From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mergeNixOSModules: init for merging NixOS configurations
Date: Thu, 11 Nov 2021 16:21:30 +0000
Message-ID: <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
In-Reply-To: <145507@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507/commits/dab9defd7df8ba1cb2d2b2224b8a12d73705734d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful for taking many, potentially generated, configuration files
and producing a single valid configuration file encompasing them all.

Note that care is taken to validate the input, output, and maximize
the chances of useful error messages.
---
 doc/builders/special.xml                      |  1 +
 .../special/mergeNixOSModules.section.md      | 46 +++++++++++
 .../merge-nixos-modules/default.nix           | 76 +++++++++++++++++++
 .../merge-nixos-modules/tests.nix             | 51 +++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 176 insertions(+)
 create mode 100644 doc/builders/special/mergeNixOSModules.section.md
 create mode 100644 pkgs/build-support/merge-nixos-modules/default.nix
 create mode 100644 pkgs/build-support/merge-nixos-modules/tests.nix

diff --git a/doc/builders/special.xml b/doc/builders/special.xml
index 2f84599cdd4f..26953197f147 100644
--- a/doc/builders/special.xml
+++ b/doc/builders/special.xml
@@ -7,5 +7,6 @@
  </para>
  <xi:include href="special/fhs-environments.section.xml" />
  <xi:include href="special/mkshell.section.xml" />
+ <xi:include href="special/mergeNixOSModules.section.xml" />
  <xi:include href="special/invalidateFetcherByDrvHash.section.xml" />
 </chapter>
diff --git a/doc/builders/special/mergeNixOSModules.section.md b/doc/builders/special/mergeNixOSModules.section.md
new file mode 100644
index 000000000000..616b21eefd44
--- /dev/null
+++ b/doc/builders/special/mergeNixOSModules.section.md
@@ -0,0 +1,46 @@
+# mergeNixOSModules {#sec-merge-nixos-modules}
+
+Merge multiple NixOS modules and configuration files in to a single-file module.
+
+This is for NixOS configuration files being written to servers during creation, intended for merging configuration snippets which describe the hardware properties of the host.
+As a deployer it is nice to have a single file that you fetch from the remote to describe the host, especially when you're integrating with existing asset databases and tooling.
+
+Note that each provided NixOS module must be self-contained and have no relative references.
+
+Accepted arguments are:
+
+- `name`
+        Name of the resulting configuration file. Default: `configuration.nix`.
+        Note the result of this builder will be a single-file output, ie: `/nix/store/<hash>-${name}`.
+- `moduleFiles`
+        A list of files containing NixOS modules to merge together.
+
+## Example
+
+```nix
+# example.nix
+let
+  pkgs = import <nixpkgs> {};
+
+  configA = pkgs.writeText "configA.nix" ''
+    { config, pkgs, ... }: {
+      services.configA.enable = true;
+      environment.systemPackages = with pkgs; [ hello ];
+    }
+  '';
+
+  configB = pkgs.writeText "configB.nix" ''
+    {
+      services.configB.enable = true;
+    }
+  '';
+in
+{
+  myConfigFile = pkgs.mergeNixOSModules {
+    name = "configuration.nix";
+    moduleFiles = [ configA configB ];
+  };
+}
+```
+
+Running `nix-build ./example.nix -A myConfigFile` will produce a single file containing both configA and configB.
diff --git a/pkgs/build-support/merge-nixos-modules/default.nix b/pkgs/build-support/merge-nixos-modules/default.nix
new file mode 100644
index 000000000000..8546738d802a
--- /dev/null
+++ b/pkgs/build-support/merge-nixos-modules/default.nix
@@ -0,0 +1,76 @@
+{ lib, runCommand, nixpkgs-fmt, nix }:
+# Merge a list of self contained NixOS modules together in to a single file.
+# Note: since these modules will be aggregated in to a new, single file, they
+# should not refer to other files using relative paths.
+{
+  # The name of the resulting file. Note the result of this builder is
+  # a single-file output, ie: /nix/store/<hash>-${name}
+  name ? "configuration.nix"
+
+  # A list of files containing NixOS modules to merge together.
+, moduleFiles
+}:
+let
+  validateOneScript = file:
+    ''
+      printf "Validating file %s...\n" ${lib.escapeShellArg file};
+      if ! nix-instantiate --parse ${lib.escapeShellArg file} > /dev/null; then
+        cat -n ${lib.escapeShellArg file}
+        invalid=1
+      else
+        echo "....Ok."
+      fi
+    '';
+
+  validateListScript = files: lib.concatMapStringsSep "\n" validateOneScript files;
+
+  produceOneScript = file:
+    let
+      template = ''
+        {
+          _file = "${name}:merged-from:%s";
+          imports = [ (%s) ];
+        }
+      '';
+    in
+    ''
+      printf ${lib.escapeShellArg template} ${lib.escapeShellArg file} "$(cat ${lib.escapeShellArg file})"
+    '';
+
+  importListScript = files: lib.concatMapStringsSep "\n" produceOneScript files;
+
+in
+runCommand name
+{
+  buildInputs = [ nixpkgs-fmt nix ];
+} ''
+  export NIX_STATE_DIR=$TMPDIR
+
+  (
+    invalid=0
+    echo "Validating the input configuration files before merging..."
+    ${validateListScript moduleFiles}
+
+    if [ $invalid -ne 0 ]; then
+      echo "Input modules failed validation, cannot merge."
+      exit 1
+    fi
+  )
+
+  (
+    echo '{ imports = [';
+    ${importListScript moduleFiles}
+    echo ']; }'
+  ) > $out
+
+  echo "Formatting the merged configuration file..."
+  nixpkgs-fmt "$out"
+
+  (
+    invalid=0
+    ${validateOneScript (builtins.placeholder "out")}
+    exit $invalid
+  )
+''
+
+
diff --git a/pkgs/build-support/merge-nixos-modules/tests.nix b/pkgs/build-support/merge-nixos-modules/tests.nix
new file mode 100644
index 000000000000..df1c2dbefd24
--- /dev/null
+++ b/pkgs/build-support/merge-nixos-modules/tests.nix
@@ -0,0 +1,51 @@
+let
+  pkgs = import ../../.. { };
+
+  configA = pkgs.writeText "configA.nix" ''
+    { config, pkgs, ... }: {
+      services.configA.enable = true;
+      networking.hostName = "example";
+      environment.systemPackages = with pkgs; [ hello ];
+    }
+  '';
+
+  configB = pkgs.writeText "configB.nix" ''
+    { config, pkgs, ... }: {
+      services.configB.enable = true;
+    }
+  '';
+
+  configC = pkgs.writeText "configC.nix" ''
+    { config, pkgs, ... }: {
+      services.configC.enable = true;
+    }
+  '';
+
+  configBroken = pkgs.writeText "configBroken.nix" ''
+    { config, pkgs, ... }: {
+      services.configBroken.enable =
+    }
+  '';
+in
+{
+  none = pkgs.mergeNixOSModules {
+    name = "merge-none.nix";
+    moduleFiles = [ ];
+  };
+
+  one = pkgs.mergeNixOSModules {
+    name = "merge-one.nix";
+    moduleFiles = [ configA ];
+  };
+
+  many = pkgs.mergeNixOSModules {
+    name = "merge-many.nix";
+    moduleFiles = [ configA configB configC configC configC ];
+  };
+
+  broken = pkgs.mergeNixOSModules {
+    name = "merge-broken.nix";
+    moduleFiles = [ configA configB configC configBroken configBroken ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77204bf11211..c03cb935b49a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -723,6 +723,8 @@ with pkgs;
 
   replaceDependency = callPackage ../build-support/replace-dependency.nix { };
 
+  mergeNixOSModules = callPackage ../build-support/merge-nixos-modules { };
+
   nukeReferences = callPackage ../build-support/nuke-references {
     inherit (darwin) signingUtils;
   };
