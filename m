From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/sd-confinement: Switch to description attr
Date: Sun, 28 Nov 2021 00:49:14 +0000
Message-ID: <147639.patch.3d29fd294070@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639/commits/3d29fd294070f1ffba9e74ad731d7e62402063c4
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only a code style change, since with the port to Python in
1320f23a6b5517e73bb886ffb23bec5b037914bf, the test became less readable
because the description attribute got inlined in the individual
testScript snippet in a series of "with subtest(...):".

While I do welcome the port to Python, I think this also made the code
harder to follow because every testScript now contains additional
boilerplate.

The reason why the descriptions got inlined was probably because at the
time we were using "Black" (a Python code formatter), which would barf
if a description would exceed a certain amount of characters.

However, since Black is no longer used and we switched to a linter a
long time ago (c362a28fcf2621fd3b6d6a96c821e9af9d123e21), so we can now
re-introduce the description attribute.

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/tests/systemd-confinement.nix | 117 ++++++++++++++--------------
 1 file changed, 59 insertions(+), 58 deletions(-)

diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
index f4ad20e9672b..5e4e27092c94 100644
--- a/nixos/tests/systemd-confinement.nix
+++ b/nixos/tests/systemd-confinement.nix
@@ -19,7 +19,7 @@ import ./make-test-python.nix {
       exit "''${ret:-1}"
     '';
 
-    mkTestStep = num: { config ? {}, testScript }: {
+    mkTestStep = num: { description, config ? {}, testScript }: {
       systemd.sockets."test${toString num}" = {
         description = "Socket for Test Service ${toString num}";
         wantedBy = [ "sockets.target" ];
@@ -37,45 +37,46 @@ import ./make-test-python.nix {
       } // removeAttrs config [ "confinement" "serviceConfig" ];
 
       __testSteps = lib.mkOrder num (''
-        machine.succeed("echo ${toString num} > /teststep")
+        with subtest('${lib.escape ["'" "\\"] description}'):
+          machine.succeed("echo ${toString num} > /teststep")
       '' + testScript);
     };
 
   in {
     imports = lib.imap1 mkTestStep [
-      { config.confinement.mode = "chroot-only";
+      { description = "chroot-only confinement";
+        config.confinement.mode = "chroot-only";
         testScript = ''
-          with subtest("chroot-only confinement"):
-              paths = machine.succeed('chroot-exec ls -1 / | paste -sd,').strip()
-              assert_eq(paths, "bin,nix,run")
-              uid = machine.succeed('chroot-exec id -u').strip()
-              assert_eq(uid, "0")
-              machine.succeed("chroot-exec chown 65534 /bin")
+          paths = machine.succeed('chroot-exec ls -1 / | paste -sd,').strip()
+          assert_eq(paths, "bin,nix,run")
+          uid = machine.succeed('chroot-exec id -u').strip()
+          assert_eq(uid, "0")
+          machine.succeed("chroot-exec chown 65534 /bin")
         '';
       }
-      { testScript = ''
-          with subtest("full confinement with APIVFS"):
-              machine.fail("chroot-exec ls -l /etc")
-              machine.fail("chroot-exec chown 65534 /bin")
-              assert_eq(machine.succeed('chroot-exec id -u').strip(), "0")
-              machine.succeed("chroot-exec chown 0 /bin")
+      { description = "full confinement with APIVFS";
+        testScript = ''
+          machine.fail("chroot-exec ls -l /etc")
+          machine.fail("chroot-exec chown 65534 /bin")
+          assert_eq(machine.succeed('chroot-exec id -u').strip(), "0")
+          machine.succeed("chroot-exec chown 0 /bin")
         '';
       }
-      { config.serviceConfig.BindReadOnlyPaths = [ "/etc" ];
+      { description = "check existence of bind-mounted /etc";
+        config.serviceConfig.BindReadOnlyPaths = [ "/etc" ];
         testScript = ''
-          with subtest("check existence of bind-mounted /etc"):
-              passwd = machine.succeed('chroot-exec cat /etc/passwd').strip()
-              assert len(passwd) > 0, "/etc/passwd must not be empty"
+          passwd = machine.succeed('chroot-exec cat /etc/passwd').strip()
+          assert len(passwd) > 0, "/etc/passwd must not be empty"
         '';
       }
-      { config.serviceConfig.User = "chroot-testuser";
+      { description = "check if User/Group really runs as non-root";
+        config.serviceConfig.User = "chroot-testuser";
         config.serviceConfig.Group = "chroot-testgroup";
         testScript = ''
-          with subtest("check if User/Group really runs as non-root"):
-              machine.succeed("chroot-exec ls -l /dev")
-              uid = machine.succeed('chroot-exec id -u').strip()
-              assert uid != "0", "UID of chroot-testuser shouldn't be 0"
-              machine.fail("chroot-exec touch /bin/test")
+          machine.succeed("chroot-exec ls -l /dev")
+          uid = machine.succeed('chroot-exec id -u').strip()
+          assert uid != "0", "UID of chroot-testuser shouldn't be 0"
+          machine.fail("chroot-exec touch /bin/test")
         '';
       }
       (let
@@ -83,67 +84,67 @@ import ./make-test-python.nix {
           target = pkgs.writeText "symlink-target" "got me\n";
         } "ln -s \"$target\" \"$out\"";
       in {
+        description = "check if symlinks are properly bind-mounted";
         config.confinement.packages = lib.singleton symlink;
         testScript = ''
-          with subtest("check if symlinks are properly bind-mounted"):
-              machine.fail("chroot-exec test -e /etc")
-              text = machine.succeed('chroot-exec cat ${symlink}').strip()
-              assert_eq(text, "got me")
+          machine.fail("chroot-exec test -e /etc")
+          text = machine.succeed('chroot-exec cat ${symlink}').strip()
+          assert_eq(text, "got me")
         '';
       })
-      { config.serviceConfig.User = "chroot-testuser";
+      { description = "check if StateDirectory works";
+        config.serviceConfig.User = "chroot-testuser";
         config.serviceConfig.Group = "chroot-testgroup";
         config.serviceConfig.StateDirectory = "testme";
         testScript = ''
-          with subtest("check if StateDirectory works"):
-              machine.succeed("chroot-exec touch /tmp/canary")
-              machine.succeed('chroot-exec "echo works > /var/lib/testme/foo"')
-              machine.succeed('test "$(< /var/lib/testme/foo)" = works')
-              machine.succeed("test ! -e /tmp/canary")
+          machine.succeed("chroot-exec touch /tmp/canary")
+          machine.succeed('chroot-exec "echo works > /var/lib/testme/foo"')
+          machine.succeed('test "$(< /var/lib/testme/foo)" = works')
+          machine.succeed("test ! -e /tmp/canary")
         '';
       }
-      { testScript = ''
-          with subtest("check if /bin/sh works"):
-              machine.succeed(
-                  "chroot-exec test -e /bin/sh",
-                  'test "$(chroot-exec \'/bin/sh -c "echo bar"\')" = bar',
-              )
+      { description = "check if /bin/sh works";
+        testScript = ''
+          machine.succeed(
+            "chroot-exec test -e /bin/sh",
+            'test "$(chroot-exec \'/bin/sh -c "echo bar"\')" = bar',
+          )
         '';
       }
-      { config.confinement.binSh = null;
+      { description = "check if suppressing /bin/sh works";
+        config.confinement.binSh = null;
         testScript = ''
-          with subtest("check if suppressing /bin/sh works"):
-              machine.succeed("chroot-exec test ! -e /bin/sh")
-              machine.succeed('test "$(chroot-exec \'/bin/sh -c "echo foo"\')" != foo')
+          machine.succeed("chroot-exec test ! -e /bin/sh")
+          machine.succeed('test "$(chroot-exec \'/bin/sh -c "echo foo"\')" != foo')
         '';
       }
-      { config.confinement.binSh = "${pkgs.hello}/bin/hello";
+      { description = "check if we can set /bin/sh to something different";
+        config.confinement.binSh = "${pkgs.hello}/bin/hello";
         testScript = ''
-          with subtest("check if we can set /bin/sh to something different"):
-              machine.succeed("chroot-exec test -e /bin/sh")
-              machine.succeed('test "$(chroot-exec /bin/sh -g foo)" = foo')
+          machine.succeed("chroot-exec test -e /bin/sh")
+          machine.succeed('test "$(chroot-exec /bin/sh -g foo)" = foo')
         '';
       }
-      { config.environment.FOOBAR = pkgs.writeText "foobar" "eek\n";
+      { description = "check if only Exec* dependencies are included";
+        config.environment.FOOBAR = pkgs.writeText "foobar" "eek\n";
         testScript = ''
-          with subtest("check if only Exec* dependencies are included"):
-              machine.succeed('test "$(chroot-exec \'cat "$FOOBAR"\')" != eek')
+          machine.succeed('test "$(chroot-exec \'cat "$FOOBAR"\')" != eek')
         '';
       }
-      { config.environment.FOOBAR = pkgs.writeText "foobar" "eek\n";
+      { description = "check if all unit dependencies are included";
+        config.environment.FOOBAR = pkgs.writeText "foobar" "eek\n";
         config.confinement.fullUnit = true;
         testScript = ''
-          with subtest("check if all unit dependencies are included"):
-              machine.succeed('test "$(chroot-exec \'cat "$FOOBAR"\')" = eek')
+          machine.succeed('test "$(chroot-exec \'cat "$FOOBAR"\')" = eek')
         '';
       }
-      { config.serviceConfig.UMask = "0077";
+      { description = "check if umask affects leading store directories";
+        config.serviceConfig.UMask = "0077";
         config.serviceConfig.User = "chroot-testuser";
         config.serviceConfig.Group = "chroot-testgroup";
         config.confinement.mode = "chroot-only";
         testScript = ''
-          with subtest("check if umask affects leading store directories"):
-              machine.succeed('chroot-exec \'namei -m "$_"\' >&2')
+          machine.succeed('chroot-exec \'namei -m "$_"\' >&2')
         '';
       }
     ];
