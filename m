From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/mutable-users: Check no uid is reused
Date: Thu, 16 Dec 2021 20:04:39 +0000
Message-ID: <151010.patch.f488db75ae0f@nixpkgs.nixlore.dev>
In-Reply-To: <151010@nixpkgs.nixlore.dev>
References: <151010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151010/commits/f488db75ae0fa4e4e5ada8760c4975a6247f9ee6
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mutable-users.nix | 124 +++++++++++++++++++++++++++++++++-
 1 file changed, 122 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/mutable-users.nix b/nixos/tests/mutable-users.nix
index ebe32e6487ef..9a5855a8e8f9 100644
--- a/nixos/tests/mutable-users.nix
+++ b/nixos/tests/mutable-users.nix
@@ -1,12 +1,46 @@
 # Mutable users tests.
 
-import ./make-test-python.nix ({ pkgs, ...} : {
+import ./make-test-python.nix ({ pkgs, lib, ...} : {
   name = "mutable-users";
   meta = with pkgs.lib.maintainers; {
     maintainers = [ gleber ];
   };
 
-  nodes = {
+  nodes = let
+    maybeOutOfUids = i: { ... }: {
+      users.mutableUsers = false;
+
+      specialisation.first = {
+        inheritParentConfig = true;
+        configuration = {
+          users = {
+            extraUsers = lib.fold (a: b: a // b) { } (builtins.map (i: {
+              "test${builtins.toString i}" = {
+              group = "test";
+              home = "/var/empty";
+              shell = pkgs.nologin;
+              isSystemUser = true;
+            };
+          }) (lib.range 1 i));
+            extraGroups.test = { name = "test"; };
+          };
+        };
+      };
+
+      specialisation.second = {
+        inheritParentConfig = true;
+        configuration = {};
+      };
+
+      specialisation.third = {
+        inheritParentConfig = true;
+        configuration = {
+          users.users.whichuid.isSystemUser = true;
+          users.users.whichuid.group = "whichuid";
+          users.groups.whichuid = {};
+        };
+      };
+    }; in {
     machine = { ... }: {
       users.mutableUsers = false;
     };
@@ -14,13 +48,99 @@ import ./make-test-python.nix ({ pkgs, ...} : {
       users.mutableUsers = true;
       users.users.dry-test.isNormalUser = true;
     };
+    noUidReuse = { ... }: {
+      users.mutableUsers = false;
+
+      specialisation.first = {
+        inheritParentConfig = true;
+        configuration = {
+          users.users.test0.isNormalUser = true;
+        };
+      };
+
+      specialisation.second = {
+        inheritParentConfig = true;
+        configuration = {};
+      };
+
+      specialisation.third = {
+        inheritParentConfig = true;
+        configuration = {
+          users.users.test1.isNormalUser = true;
+        };
+      };
+    };
+    outOfUidsNoReuse = maybeOutOfUids 600;
+    notOutOfUidsNoReuse = maybeOutOfUids 599;
   };
 
   testScript = {nodes, ...}: let
     immutableSystem = nodes.machine.config.system.build.toplevel;
     mutableSystem = nodes.mutable.config.system.build.toplevel;
+    noUidReuseSystem = nodes.noUidReuse.config.system.build.toplevel;
+    outOfUidsNoReuseSystem = nodes.outOfUidsNoReuse.config.system.build.toplevel;
+    notOutOfUidsNoReuseSystem = nodes.notOutOfUidsNoReuse.config.system.build.toplevel;
   in ''
+    noUidReuse.start()
+    outOfUidsNoReuse.start()
+    notOutOfUidsNoReuse.start()
     machine.start()
+
+
+    noUidReuse.wait_for_unit("default.target")
+
+    assert "test0:x:" not in noUidReuse.succeed("cat /etc/passwd")
+    assert "test1:x:" not in noUidReuse.succeed("cat /etc/passwd")
+
+    noUidReuse.succeed("${noUidReuseSystem}/bin/switch-to-configuration test")
+    noUidReuse.succeed("/run/current-system/specialisation/first/bin/switch-to-configuration test")
+    assert "test0:x:1000:" in noUidReuse.succeed("cat /etc/passwd")
+    assert "test1:x:" not in noUidReuse.succeed("cat /etc/passwd")
+
+    noUidReuse.succeed("${noUidReuseSystem}/bin/switch-to-configuration test")
+    noUidReuse.succeed("/run/current-system/specialisation/second/bin/switch-to-configuration test")
+    assert "test0:x:" not in noUidReuse.succeed("cat /etc/passwd")
+    assert "test1:x:" not in noUidReuse.succeed("cat /etc/passwd")
+
+    noUidReuse.succeed("${noUidReuseSystem}/bin/switch-to-configuration test")
+    noUidReuse.succeed("/run/current-system/specialisation/third/bin/switch-to-configuration test")
+    assert "test0:x:" not in noUidReuse.succeed("cat /etc/passwd")
+    assert "test1:x:1001:" in noUidReuse.succeed("cat /etc/passwd")
+
+
+    outOfUidsNoReuse.wait_for_unit("default.target")
+
+    outOfUidsNoReuse.succeed("${outOfUidsNoReuseSystem}/bin/switch-to-configuration test")
+    outOfUidsNoReuse.succeed("/run/current-system/specialisation/first/bin/switch-to-configuration test")
+    assert "test" in outOfUidsNoReuse.succeed("cat /etc/passwd")
+
+    outOfUidsNoReuse.succeed("${outOfUidsNoReuseSystem}/bin/switch-to-configuration test")
+    outOfUidsNoReuse.succeed("/run/current-system/specialisation/second/bin/switch-to-configuration test")
+    assert "test" not in outOfUidsNoReuse.succeed("cat /etc/passwd")
+    assert "whichuid:x:" not in outOfUidsNoReuse.succeed("cat /etc/passwd")
+
+    outOfUidsNoReuse.succeed("${outOfUidsNoReuseSystem}/bin/switch-to-configuration test")
+    assert "Activation script snippet 'users' failed" in outOfUidsNoReuse.fail("/run/current-system/specialisation/third/bin/switch-to-configuration test")
+    assert "whichuid:x:" not in outOfUidsNoReuse.succeed("cat /etc/passwd")
+
+
+    notOutOfUidsNoReuse.wait_for_unit("default.target")
+
+    notOutOfUidsNoReuse.succeed("${notOutOfUidsNoReuseSystem}/bin/switch-to-configuration test")
+    notOutOfUidsNoReuse.succeed("/run/current-system/specialisation/first/bin/switch-to-configuration test")
+    assert "test" in notOutOfUidsNoReuse.succeed("cat /etc/passwd")
+    assert ":x:400:" not in notOutOfUidsNoReuse.succeed("cat /etc/passwd")
+
+    notOutOfUidsNoReuse.succeed("${notOutOfUidsNoReuseSystem}/bin/switch-to-configuration test")
+    notOutOfUidsNoReuse.succeed("/run/current-system/specialisation/second/bin/switch-to-configuration test")
+    assert "test" not in notOutOfUidsNoReuse.succeed("cat /etc/passwd")
+    assert "whichuid:x:" not in notOutOfUidsNoReuse.succeed("cat /etc/passwd")
+
+    notOutOfUidsNoReuse.succeed("${notOutOfUidsNoReuseSystem}/bin/switch-to-configuration test")
+    notOutOfUidsNoReuse.succeed("/run/current-system/specialisation/third/bin/switch-to-configuration test")
+    assert "whichuid:x:400:" in notOutOfUidsNoReuse.succeed("cat /etc/passwd")
+
+
     machine.wait_for_unit("default.target")
 
     # Machine starts in immutable mode. Add a user and test if reactivating
