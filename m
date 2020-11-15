From: "Echo Nolan" <echo@echonolan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/xidlehook: new service
Date: Sun, 15 Nov 2020 02:33:26 +0000
Message-ID: <103857.patch.f5477c614543@nixpkgs.nixlore.dev>
In-Reply-To: <103857@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857/commits/f5477c614543c094673a40100ec636eb3ba5a653
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a service for xidlehook so it can be automatically managed by systemd
like xautolock is. We already had a package for it.
---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/x11/xidlehook.nix | 145 +++++++++++++++++++++++
 nixos/tests/all-tests.nix                |   1 +
 nixos/tests/xidlehook.nix                |  37 ++++++
 4 files changed, 184 insertions(+)
 create mode 100644 nixos/modules/services/x11/xidlehook.nix
 create mode 100644 nixos/tests/xidlehook.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0a38fa317305..0487865f3885 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -952,6 +952,7 @@
   ./services/x11/xautolock.nix
   ./services/x11/xbanish.nix
   ./services/x11/xfs.nix
+  ./services/x11/xidlehook.nix
   ./services/x11/xserver.nix
   ./system/activation/activation-script.nix
   ./system/activation/top-level.nix
diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
new file mode 100644
index 000000000000..3fc287c82845
--- /dev/null
+++ b/nixos/modules/services/x11/xidlehook.nix
@@ -0,0 +1,145 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.xidlehook;
+in
+  {
+    options = {
+      services.xserver.xidlehook = {
+        enable = mkEnableOption "xidlehook";
+
+        notWhenFullscreen = mkOption {
+          default = true;
+          description = "Whether to lock the screen when an application is fullscreened.";
+          type = types.bool;
+        };
+
+        notWhenAudio = mkOption {
+          default = false;
+          description = "Whether to lock the screen when audio is playing.";
+          type = types.bool;
+        };
+
+        socket = mkOption {
+          default = ".local/xidlehook.socket";
+          description = ''
+            Socket file for controlling the daemon. The path is relative to the
+            user's home directory. Set to null to not have one.
+          '';
+          type = types.nullOr types.str;
+        };
+
+        timerPkgs = mkOption {
+          default = with pkgs; [xorg.xrandr gawk i3lock-fancy-rapid];
+          description = "Packages added to PATH for the timer commands.";
+        };
+
+        timers = mkOption {
+          default = let brightnessCmd = tgt:
+            "xrandr --output $(xrandr | awk '/ connected/{print $1}') --brightness ${toString tgt} ; " +
+            "echo brightness ${toString tgt}"; in
+          [
+            {
+              seconds = 5*60-5;
+              command = brightnessCmd 0.5;
+              canceller = brightnessCmd 1;
+            }
+            {
+              seconds = 5;
+              command = brightnessCmd 1 + " ; i3lock-fancy-rapid 10 5";
+            }
+          ];
+          description = ''
+            List of commands to run after the screen has been idle for a given \
+            amount of time. N.B. times are cumulative here - in the example \
+            below the first command runs after the screen is idle for 60 \
+            seconds and the second command runs after the screen has been idle \
+            for 70 seconds.
+          '';
+
+          type = with types; listOf (
+            submodule {
+              options = {
+                seconds = mkOption {
+                  type = ints.unsigned;
+                  description = ''
+                    How long to wait while the screen is idle before running \
+                    the command.
+                  '';
+                };
+
+                command = mkOption {
+                  type = str;
+                  description = "Command to run. Passed through sh -c.";
+                };
+
+                canceller = mkOption {
+                  type = str;
+                  description = ''
+                    The canceller is what is invoked when the user becomes \
+                    active after the timer has gone off, but before the next \
+                    timer (if any). Pass an empty string to not have one.
+                  '';
+                  default = "";
+                };
+              };
+            }
+          );
+
+          example = [
+            { seconds = 60;
+              command = "${pkgs.libnotify}/bin/notify-send \"Locking soon\"";
+            }
+            { seconds = 10;
+              command = "{pkgs.i3lock}/bin/i3lock";
+            }
+          ];
+        };
+
+
+        extraOptions = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          description = ''
+            Additional command-line arguments to pass to
+            <command>xidlehook</command>.
+          '';
+        };
+      };
+    };
+
+    config = mkIf cfg.enable {
+      environment.systemPackages = with pkgs; [ xidlehook ];
+      systemd.user.services.xidlehook = with lib;
+        let socketEscaped = "\${HOME}/" + strings.escapeShellArg cfg.socket; in {
+        description = "xidlehook service";
+        wantedBy = [ "graphical-session.target" ];
+        partOf = [ "graphical-session.target" ];
+        path = cfg.timerPkgs;
+        preStart = optionalString (!(isNull cfg.socket))
+          "mkdir -p $(dirname ${socketEscaped}) ; rm -f ${socketEscaped}";
+        serviceConfig = {
+          ExecStart = strings.concatStringsSep " " ([
+            "${pkgs.xidlehook}/bin/xidlehook"
+          ] ++ optional cfg.notWhenFullscreen
+            "--not-when-fullscreen"
+          ++ optional cfg.notWhenAudio
+            "--not-when-audio"
+          ++ [(strings.escapeShellArgs (lists.concatMap (timer:
+            ["--timer" (toString timer.seconds) timer.command timer.canceller])
+            cfg.timers))]
+          ++ optional (!(isNull cfg.socket)) "--socket ${socketEscaped}"
+          ++ cfg.extraOptions);
+          Restart = "always";
+        };
+      };
+      assertions = [
+        {
+          assertion = lib.lists.length cfg.timers != 0;
+          message = "You must specify at least one timer for xidlehook.";
+        }
+      ];
+    };
+  }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 868f15a1da37..a86caf911d2d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -385,6 +385,7 @@ in
   xandikos = handleTest ./xandikos.nix {};
   xautolock = handleTest ./xautolock.nix {};
   xfce = handleTest ./xfce.nix {};
+  xidlehook = handleTest ./xidlehook.nix {};
   xmonad = handleTest ./xmonad.nix {};
   xrdp = handleTest ./xrdp.nix {};
   xss-lock = handleTest ./xss-lock.nix {};
diff --git a/nixos/tests/xidlehook.nix b/nixos/tests/xidlehook.nix
new file mode 100644
index 000000000000..b01883b46c0a
--- /dev/null
+++ b/nixos/tests/xidlehook.nix
@@ -0,0 +1,37 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+
+with lib;
+
+{
+  name = "xidlehook";
+  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ enolan ];
+
+  machine = {
+    imports = [ ./common/x11.nix ./common/user-account.nix ];
+
+    test-support.displayManager.auto.user = "bob";
+    services.xserver.xidlehook = {
+      enable = true;
+      timers = [
+        { seconds = 10;
+          command = "touch ~/timer1";
+        }
+        { seconds = 15;
+          command = "touch ~/timer2";
+        }
+      ];
+    };
+
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_x()
+    machine.fail("cat ~bob/timer1 && ~bob/timer2")
+    machine.sleep(15)
+    machine.succeed("cat ~bob/timer1")
+    machine.fail("cat ~bob/timer2")
+    machine.sleep(15)
+    machine.succeed("cat ~bob/timer1 && cat ~bob/timer2")
+  '';
+})
