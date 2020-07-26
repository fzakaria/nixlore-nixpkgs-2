From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] oci-tools: Run nixpkgs-fmt on pkgs/build-support/oci-tools/default.nix
Date: Sun, 26 Jul 2020 14:52:58 +0000
Message-ID: <93923.patch.beee1c6cc974@nixpkgs.nixlore.dev>
In-Reply-To: <93923@nixpkgs.nixlore.dev>
References: <93923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93923/commits/beee1c6cc974b31a824a2cc50452ea18d2dafbdc
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/oci-tools/default.nix | 118 ++++++++++++-----------
 1 file changed, 60 insertions(+), 58 deletions(-)

diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
index 18b238033ffd..7e0ed5115107 100644
--- a/pkgs/build-support/oci-tools/default.nix
+++ b/pkgs/build-support/oci-tools/default.nix
@@ -3,76 +3,78 @@
 {
   buildContainer =
     { args
-    , mounts ? {}
+    , mounts ? { }
     , os ? "linux"
     , arch ? "x86_64"
     , readonly ? false
     }:
-  let
-    sysMounts = {
-      "/proc" = {
-        type = "proc";
-        source = "proc";
-      };
-      "/dev" = {
-        type = "tmpfs";
-        source = "tmpfs";
-        options = [ "nosuid" "strictatime" "mode=755" "size=65536k" ];
-      };
-      "/dev/pts" = {
-        type = "devpts";
-        source = "devpts";
-        options = [ "nosuid" "noexec" "newinstance" "ptmxmode=0666" "mode=755" "gid=5" ];
-      };
-      "/dev/shm" = {
-        type = "tmpfs";
-        source = "shm";
-        options = [ "nosuid" "noexec" "nodev" "mode=1777" "size=65536k" ];
-      };
-      "/dev/mqueue" = {
-        type = "mqueue";
-        source = "mqueue";
-        options = [ "nosuid" "noexec" "nodev" ];
-      };
-      "/sys" = {
-        type = "sysfs";
-        source = "sysfs";
-        options = [ "nosuid" "noexec" "nodev" "ro" ];
-      };
-      "/sys/fs/cgroup" = {
-        type = "cgroup";
-        source = "cgroup";
-        options = [ "nosuid" "noexec" "nodev" "realatime" "ro" ];
-      };
-    };
-    config = writeText "config.json" (builtins.toJSON {
-      ociVersion = "1.0.0";
-      platform = {
-        inherit os arch;
+    let
+      sysMounts = {
+        "/proc" = {
+          type = "proc";
+          source = "proc";
+        };
+        "/dev" = {
+          type = "tmpfs";
+          source = "tmpfs";
+          options = [ "nosuid" "strictatime" "mode=755" "size=65536k" ];
+        };
+        "/dev/pts" = {
+          type = "devpts";
+          source = "devpts";
+          options = [ "nosuid" "noexec" "newinstance" "ptmxmode=0666" "mode=755" "gid=5" ];
+        };
+        "/dev/shm" = {
+          type = "tmpfs";
+          source = "shm";
+          options = [ "nosuid" "noexec" "nodev" "mode=1777" "size=65536k" ];
+        };
+        "/dev/mqueue" = {
+          type = "mqueue";
+          source = "mqueue";
+          options = [ "nosuid" "noexec" "nodev" ];
+        };
+        "/sys" = {
+          type = "sysfs";
+          source = "sysfs";
+          options = [ "nosuid" "noexec" "nodev" "ro" ];
+        };
+        "/sys/fs/cgroup" = {
+          type = "cgroup";
+          source = "cgroup";
+          options = [ "nosuid" "noexec" "nodev" "realatime" "ro" ];
+        };
       };
+      config = writeText "config.json" (builtins.toJSON {
+        ociVersion = "1.0.0";
+        platform = {
+          inherit os arch;
+        };
 
-      linux = {
-        namespaces = map (type: { inherit type; }) [ "pid" "network" "mount" "ipc" "uts" ];
-      };
+        linux = {
+          namespaces = map (type: { inherit type; }) [ "pid" "network" "mount" "ipc" "uts" ];
+        };
 
-      root = { path = "rootfs"; inherit readonly; };
+        root = { path = "rootfs"; inherit readonly; };
 
-      process = {
-        inherit args;
-        user = { uid = 0; gid = 0; };
-        cwd = "/";
-      };
+        process = {
+          inherit args;
+          user = { uid = 0; gid = 0; };
+          cwd = "/";
+        };
 
-      mounts = lib.mapAttrsToList (destination: { type, source, options ? null }: {
-        inherit destination type source options;
-      }) sysMounts;
-    });
-  in
-    runCommand "join" {} ''
+        mounts = lib.mapAttrsToList
+          (destination: { type, source, options ? null }: {
+            inherit destination type source options;
+          })
+          sysMounts;
+      });
+    in
+    runCommand "join"
+      { } ''
       set -o pipefail
       mkdir -p $out/rootfs/{dev,proc,sys}
       cp ${config} $out/config.json
       xargs tar c < ${writeReferencesToFile args} | tar -xC $out/rootfs/
     '';
 }
-
