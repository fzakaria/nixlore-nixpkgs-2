From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wrappers: ensure wrapped binaries exist
Date: Mon, 22 Mar 2021 08:43:38 +0000
Message-ID: <117188.patch.1cf8a26bd4ad@nixpkgs.nixlore.dev>
In-Reply-To: <117188@nixpkgs.nixlore.dev>
References: <117188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117188/commits/1cf8a26bd4add5cd0ed9d889726929e03b5a3709
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 170 +++++++++++---------
 1 file changed, 98 insertions(+), 72 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 3cbf22fea7a9..5f4fdcbf5d56 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -7,47 +7,64 @@ let
 
   programs =
     (lib.mapAttrsToList
-      (n: v: (if v ? program then v else v // {program=n;}))
+      (n: v: (if v ? program then v else v // { program = n; }))
       wrappers);
 
   securityWrapper = pkgs.callPackage ./wrapper.nix {
     inherit parentWrapperDir;
   };
 
+  wrappersDrv = pkgs.runCommandNoCCLocal "ensure-wrappers-exist" { } (lib.concatMapStringsSep "\n"
+    (e: ''
+      # make sure we produce output
+      mkdir -p $out
+
+      if [[ ${e.source} =~ /nix/store ]]; then
+        if [ ! -e "${e.source}" ]; then
+          echo "ERROR: Wrapped binary not found in store: ${e.source}. Aborting!"
+          exit 1
+        fi
+      else
+        echo "Wrapper points to binary outside store, ignoring it: ${e.source}"
+      fi
+    '')
+    (builtins.attrValues wrappers));
+
+
   ###### Activation script for the setcap wrappers
   mkSetcapProgram =
     { program
     , capabilities
     , source
-    , owner  ? "nobody"
-    , group  ? "nogroup"
+    , owner ? "nobody"
+    , group ? "nogroup"
     , permissions ? "u+rx,g+x,o+x"
     , ...
     }:
-    assert (lib.versionAtLeast (lib.getVersion config.boot.kernelPackages.kernel) "4.3");
-    ''
-      cp ${securityWrapper}/bin/security-wrapper $wrapperDir/${program}
-      echo -n "${source}" > $wrapperDir/${program}.real
-
-      # Prevent races
-      chmod 0000 $wrapperDir/${program}
-      chown ${owner}.${group} $wrapperDir/${program}
-
-      # Set desired capabilities on the file plus cap_setpcap so
-      # the wrapper program can elevate the capabilities set on
-      # its file into the Ambient set.
-      ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" $wrapperDir/${program}
-
-      # Set the executable bit
-      chmod ${permissions} $wrapperDir/${program}
-    '';
+      assert (lib.versionAtLeast (lib.getVersion config.boot.kernelPackages.kernel) "4.3");
+      ''
+        cp ${securityWrapper}/bin/security-wrapper $wrapperDir/${program}
+        echo -n "${source}" > $wrapperDir/${program}.real
+
+        # Prevent races
+        chmod 0000 $wrapperDir/${program}
+        chown ${owner}.${group} $wrapperDir/${program}
+
+        # Set desired capabilities on the file plus cap_setpcap so
+        # the wrapper program can elevate the capabilities set on
+        # its file into the Ambient set.
+        ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" $wrapperDir/${program}
+
+        # Set the executable bit
+        chmod ${permissions} $wrapperDir/${program}
+      '';
 
   ###### Activation script for the setuid wrappers
   mkSetuidProgram =
     { program
     , source
-    , owner  ? "nobody"
-    , group  ? "nogroup"
+    , owner ? "nobody"
+    , group ? "nogroup"
     , setuid ? false
     , setgid ? false
     , permissions ? "u+rx,g+x,o+x"
@@ -66,24 +83,30 @@ let
 
   mkWrappedPrograms =
     builtins.map
-      (s: if (s ? capabilities)
-          then mkSetcapProgram
-                 ({ owner = "root";
-                    group = "root";
-                  } // s)
-          else if
-             (s ? setuid && s.setuid) ||
-             (s ? setgid && s.setgid) ||
-             (s ? permissions)
-          then mkSetuidProgram s
-          else mkSetuidProgram
-                 ({ owner  = "root";
-                    group  = "root";
-                    setuid = true;
-                    setgid = false;
-                    permissions = "u+rx,g+x,o+x";
-                  } // s)
-      ) programs;
+      (s:
+        if (s ? capabilities)
+        then
+          mkSetcapProgram
+            ({
+              owner = "root";
+              group = "root";
+            } // s)
+        else if
+          (s ? setuid && s.setuid) ||
+          (s ? setgid && s.setgid) ||
+          (s ? permissions)
+        then mkSetuidProgram s
+        else
+          mkSetuidProgram
+            ({
+              owner = "root";
+              group = "root";
+              setuid = true;
+              setgid = false;
+              permissions = "u+rx,g+x,o+x";
+            } // s)
+      )
+      programs;
 in
 {
   imports = [
@@ -96,7 +119,7 @@ in
   options = {
     security.wrappers = lib.mkOption {
       type = lib.types.attrs;
-      default = {};
+      default = { };
       example = lib.literalExample
         ''
           { sendmail.source = "/nix/store/.../bin/sendmail";
@@ -138,9 +161,9 @@ in
     };
 
     security.wrapperDir = lib.mkOption {
-      type        = lib.types.path;
-      default     = "/run/wrappers/bin";
-      internal    = true;
+      type = lib.types.path;
+      default = "/run/wrappers/bin";
+      internal = true;
       description = ''
         This option defines the path to the wrapper programs. It
         should not be overriden.
@@ -173,34 +196,37 @@ in
 
     ###### setcap activation script
     system.activationScripts.wrappers =
-      lib.stringAfter [ "specialfs" "users" ]
-        ''
-          # Look in the system path and in the default profile for
-          # programs to be wrapped.
-          WRAPPER_PATH=${config.system.path}/bin:${config.system.path}/sbin
-
-          chmod 755 "${parentWrapperDir}"
-
-          # We want to place the tmpdirs for the wrappers to the parent dir.
-          wrapperDir=$(mktemp --directory --tmpdir="${parentWrapperDir}" wrappers.XXXXXXXXXX)
-          chmod a+rx $wrapperDir
-
-          ${lib.concatStringsSep "\n" mkWrappedPrograms}
-
-          if [ -L ${wrapperDir} ]; then
-            # Atomically replace the symlink
-            # See https://axialcorps.com/2013/07/03/atomically-replacing-files-and-directories/
-            old=$(readlink -f ${wrapperDir})
-            if [ -e ${wrapperDir}-tmp ]; then
-              rm --force --recursive ${wrapperDir}-tmp
-            fi
-            ln --symbolic --force --no-dereference $wrapperDir ${wrapperDir}-tmp
-            mv --no-target-directory ${wrapperDir}-tmp ${wrapperDir}
-            rm --force --recursive $old
-          else
-            # For initial setup
-            ln --symbolic $wrapperDir ${wrapperDir}
+      lib.stringAfter [ "specialfs" "users" ] ''
+        # Pull in the derivation where we check that our wrapped binaries exist
+        # We don't want to do anything with it - we just need to be sure that it's referenced
+        # ${wrappersDrv}
+
+        # Look in the system path and in the default profile for
+        # programs to be wrapped.
+        WRAPPER_PATH=${config.system.path}/bin:${config.system.path}/sbin
+
+        chmod 755 "${parentWrapperDir}"
+
+        # We want to place the tmpdirs for the wrappers to the parent dir.
+        wrapperDir=$(mktemp --directory --tmpdir="${parentWrapperDir}" wrappers.XXXXXXXXXX)
+        chmod a+rx $wrapperDir
+
+        ${lib.concatStringsSep "\n" mkWrappedPrograms}
+
+        if [ -L ${wrapperDir} ]; then
+          # Atomically replace the symlink
+          # See https://axialcorps.com/2013/07/03/atomically-replacing-files-and-directories/
+          old=$(readlink -f ${wrapperDir})
+          if [ -e ${wrapperDir}-tmp ]; then
+            rm --force --recursive ${wrapperDir}-tmp
           fi
-        '';
+          ln --symbolic --force --no-dereference $wrapperDir ${wrapperDir}-tmp
+          mv --no-target-directory ${wrapperDir}-tmp ${wrapperDir}
+          rm --force --recursive $old
+        else
+          # For initial setup
+          ln --symbolic $wrapperDir ${wrapperDir}
+        fi
+      '';
   };
 }
