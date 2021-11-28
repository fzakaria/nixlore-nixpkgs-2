From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests/sd-confinement: Add test case for UMask 0077
Date: Sun, 28 Nov 2021 00:49:13 +0000
Message-ID: <147639.patch.68b0161fa47e@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639/commits/68b0161fa47e136fe1187864770eb7d6db5fc819
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just in preparation to fixing #147599, because when using
confinement with a non-root user and a restrictive UMask, the leading
directories for all of the bind mounts we need in order to execute the
program in question will get that UMask as well.

In that issue, I also suggested a workaround, which is to set the
following option:

  TemporaryFileSystem = [ "/" "/nix" "/nix/store" ];

While this works, @martined has already opened an upstream issue at
https://github.com/systemd/systemd/issues/21548 so before we jump to
introduce such ugly things as the workaround above, let's first see what
upstream has to say.

Nevertheless, this test case is there so that once we have a definitive
answer, we already have a regression test.

Signed-off-by: aszlig <aszlig@nix.build>
---
 nixos/tests/systemd-confinement.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
index 8fafb11e1e8c..f4ad20e9672b 100644
--- a/nixos/tests/systemd-confinement.nix
+++ b/nixos/tests/systemd-confinement.nix
@@ -4,7 +4,9 @@ import ./make-test-python.nix {
   machine = { pkgs, lib, ... }: let
     testServer = pkgs.writeScript "testserver.sh" ''
       #!${pkgs.runtimeShell}
-      export PATH=${lib.escapeShellArg "${pkgs.coreutils}/bin"}
+      export PATH=${lib.escapeShellArg (lib.makeBinPath [
+        pkgs.coreutils pkgs.util-linux
+      ])}
       ${lib.escapeShellArg pkgs.runtimeShell} 2>&1
       echo "exit-status:$?"
     '';
@@ -135,6 +137,15 @@ import ./make-test-python.nix {
               machine.succeed('test "$(chroot-exec \'cat "$FOOBAR"\')" = eek')
         '';
       }
+      { config.serviceConfig.UMask = "0077";
+        config.serviceConfig.User = "chroot-testuser";
+        config.serviceConfig.Group = "chroot-testgroup";
+        config.confinement.mode = "chroot-only";
+        testScript = ''
+          with subtest("check if umask affects leading store directories"):
+              machine.succeed('chroot-exec \'namei -m "$_"\' >&2')
+        '';
+      }
     ];
 
     options.__testSteps = lib.mkOption {
