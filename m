From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixosTests.firefox: use new Machine.record_audio
Date: Fri, 07 Jan 2022 23:21:28 +0000
Message-ID: <153916.patch.99ef58ab9f15@nixpkgs.nixlore.dev>
In-Reply-To: <153916@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916/commits/99ef58ab9f15e51148d30b69676a09223879d755
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/firefox.nix | 74 +++--------------------------------------
 1 file changed, 4 insertions(+), 70 deletions(-)

diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 6101fc973564..d9065d862a8b 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -13,77 +13,11 @@ import ./make-test-python.nix ({ pkgs, firefoxPackage, ... }: {
         pkgs.xdotool
       ];
 
-      # Create a virtual sound device, with mixing
-      # and all, for recording audio.
-      boot.kernelModules = [ "snd-aloop" ];
       sound.enable = true;
-      sound.extraConfig = ''
-        pcm.!default {
-          type plug
-          slave.pcm pcm.dmixer
-        }
-        pcm.dmixer {
-          type dmix
-          ipc_key 1
-          slave {
-            pcm "hw:Loopback,0,0"
-            rate 48000
-            periods 128
-            period_time 0
-            period_size 1024
-            buffer_size 8192
-          }
-        }
-        pcm.recorder {
-          type hw
-          card "Loopback"
-          device 1
-          subdevice 0
-        }
-      '';
-
-      systemd.services.audio-recorder = {
-        description = "Record NixOS test audio to /tmp/record.wav";
-        script = "${pkgs.alsa-utils}/bin/arecord -D recorder -f S16_LE -r48000 /tmp/record.wav";
-      };
-
+      virtualisation.audio = true;
     };
 
   testScript = ''
-      from contextlib import contextmanager
-
-
-      @contextmanager
-      def audio_recording(machine: Machine) -> None:
-          """
-          Perform actions while recording the
-          machine audio output.
-          """
-          machine.systemctl("start audio-recorder")
-          yield
-          machine.systemctl("stop audio-recorder")
-
-
-      def wait_for_sound(machine: Machine) -> None:
-          """
-          Wait until any sound has been emitted.
-          """
-          machine.wait_for_file("/tmp/record.wav")
-          while True:
-              # Get at most 2M of the recording
-              machine.execute("tail -c 2M /tmp/record.wav > /tmp/last")
-              # Get the exact size
-              size = int(machine.succeed("stat -c '%s' /tmp/last").strip())
-              # Compare it against /dev/zero using `cmp` (skipping 50B of WAVE header).
-              # If some non-NULL bytes are found it returns 1.
-              status, output = machine.execute(
-                  f"cmp -i 50 -n {size - 50} /tmp/last /dev/zero 2>&1"
-              )
-              if status == 1:
-                  break
-              machine.sleep(2)
-
-
       machine.wait_for_x()
 
       with subtest("Wait until Firefox has finished loading the Valgrind docs page"):
@@ -94,12 +28,12 @@ import ./make-test-python.nix ({ pkgs, firefoxPackage, ... }: {
           machine.sleep(40)
 
       with subtest("Check whether Firefox can play sound"):
-          with audio_recording(machine):
+          with machine.record_audio("record"):
               machine.succeed(
                   "firefox file://${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/phone-incoming-call.oga >&2 &"
               )
-              wait_for_sound(machine)
-          machine.copy_from_vm("/tmp/record.wav")
+              machine.wait_for_window("phone-incoming-call.oga")
+              machine.sleep(10)
 
       with subtest("Close sound test tab"):
           machine.execute("xdotool key ctrl+w")
