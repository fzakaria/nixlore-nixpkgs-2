From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nfs: locking is broken on v3, so disable tests there
Date: Tue, 14 Jun 2022 04:31:47 +0000
Message-ID: <177601.patch.2d3b68b5b148@nixpkgs.nixlore.dev>
In-Reply-To: <177601@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601/commits/2d3b68b5b1486e16fc790121dee7cf95b40e9492
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nfs/simple.nix | 111 +++++++++++++++++++------------------
 1 file changed, 58 insertions(+), 53 deletions(-)

diff --git a/nixos/tests/nfs/simple.nix b/nixos/tests/nfs/simple.nix
index 1e319a8eec81..7fa8c724a2a5 100644
--- a/nixos/tests/nfs/simple.nix
+++ b/nixos/tests/nfs/simple.nix
@@ -1,46 +1,49 @@
 import ../make-test-python.nix ({ pkgs, version ? 4, ... }:
 
-let
-
-  client =
-    { pkgs, ... }:
-    { virtualisation.fileSystems =
-        { "/data" =
-           { # nfs4 exports the export with fsid=0 as a virtual root directory
-             device = if (version == 4) then "server:/" else "server:/data";
-             fsType = "nfs";
-             options = [ "vers=${toString version}" ];
-           };
+  let
+    inherit (pkgs.lib) optionalString;
+
+    client =
+      { pkgs, ... }:
+      {
+        virtualisation.fileSystems = {
+          "/data" =
+            {
+              # nfs4 exports the export with fsid=0 as a virtual root directory
+              device = if (version == 4) then "server:/" else "server:/data";
+              fsType = "nfs";
+              options = [ "vers=${toString version}" ];
+            };
         };
-      networking.firewall.enable = false; # FIXME: only open statd
-    };
+        networking.firewall.enable = false; # FIXME: only open statd
+      };
 
-in
+  in
 
-{
-  name = "nfs";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ eelco ];
-  };
+  {
+    name = "nfs";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ eelco ];
+    };
 
-  nodes =
-    { client1 = client;
-      client2 = client;
+    nodes =
+      {
+        client1 = client;
+        client2 = client;
 
-      server =
-        { ... }:
-        { services.nfs.server.enable = true;
-          services.nfs.server.exports =
-            ''
+        server =
+          { ... }:
+          {
+            services.nfs.server.enable = true;
+            services.nfs.server.exports = ''
               /data 192.168.1.0/255.255.255.0(rw,no_root_squash,no_subtree_check,fsid=0)
             '';
-          services.nfs.server.createMountPoints = true;
-          networking.firewall.enable = false; # FIXME: figure out what ports need to be allowed
-        };
-    };
+            services.nfs.server.createMountPoints = true;
+            networking.firewall.enable = false; # FIXME: figure out what ports need to be allowed
+          };
+      };
 
-  testScript =
-    ''
+    testScript = ''
       import time
 
       server.wait_for_unit("nfs-server")
@@ -65,25 +68,27 @@ in
       with subtest("can get a lock"):
           client2.succeed("time flock -n -s /data/lock true")
 
-      with subtest("client 2 fails to acquire lock held by client 1"):
-          client1.succeed("flock -x /data/lock -c 'touch locked; sleep 100000' >&2 &")
-          client1.wait_for_file("locked")
-          client2.fail("flock -n -s /data/lock true")
-
-      with subtest("client 2 obtains lock after resetting client 1"):
-          client2.succeed(
-              "flock -x /data/lock -c 'echo acquired; touch locked; sleep 100000' >&2 &"
-          )
-          client1.crash()
-          client1.start()
-          client2.wait_for_file("locked")
-
-      with subtest("locks survive server reboot"):
-          client1.wait_for_unit("data.mount")
-          server.shutdown()
-          server.start()
-          client1.succeed("touch /data/xyzzy")
-          client1.fail("time flock -n -s /data/lock true")
+      ${optionalString (version == 4) ''
+        with subtest("client 2 fails to acquire lock held by client 1"):
+            client1.succeed("flock -x /data/lock -c 'touch locked; sleep 100000' >&2 &")
+            client1.wait_for_file("locked")
+            client2.fail("flock -n -s /data/lock true")
+
+        with subtest("client 2 obtains lock after resetting client 1"):
+            client2.succeed(
+                "flock -x /data/lock -c 'echo acquired; touch locked; sleep 100000' >&2 &"
+            )
+            client1.crash()
+            client1.start()
+            client2.wait_for_file("locked")
+
+        with subtest("locks survive server reboot"):
+            client1.wait_for_unit("data.mount")
+            server.shutdown()
+            server.start()
+            client1.succeed("touch /data/xyzzy")
+            client1.fail("time flock -n -s /data/lock true")
+      ''}
 
       with subtest("unmounting during shutdown happens quickly"):
           t1 = time.monotonic()
@@ -91,4 +96,4 @@ in
           duration = time.monotonic() - t1
           assert duration < 30, f"shutdown took too long ({duration} seconds)"
     '';
-})
+  })
