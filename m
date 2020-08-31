From: "Jonas Grosse-Holz" <aber@der-b.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/mpdscheduler: init
Date: Mon, 31 Aug 2020 14:25:01 +0000
Message-ID: <96838.patch.af672f2a27a7@nixpkgs.nixlore.dev>
In-Reply-To: <96838@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838/commits/af672f2a27a7e4b476a93a40c414a128407db51e
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix    |   1 +
 nixos/tests/mpdscheduler.nix | 130 +++++++++++++++++++++++++++++++++++
 2 files changed, 131 insertions(+)
 create mode 100644 nixos/tests/mpdscheduler.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b8e1b2b56de..69e7ba4d9cae 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -211,6 +211,7 @@ in
   morty = handleTest ./morty.nix {};
   mosquitto = handleTest ./mosquitto.nix {};
   mpd = handleTest ./mpd.nix {};
+  mpdscheduler = handleTest ./mpdscheduler.nix {};
   mumble = handleTest ./mumble.nix {};
   munin = handleTest ./munin.nix {};
   mutableUsers = handleTest ./mutable-users.nix {};
diff --git a/nixos/tests/mpdscheduler.nix b/nixos/tests/mpdscheduler.nix
new file mode 100644
index 000000000000..290b5d6c010b
--- /dev/null
+++ b/nixos/tests/mpdscheduler.nix
@@ -0,0 +1,130 @@
+import ./make-test-python.nix ({ pkgs, ... } :
+let
+  track = pkgs.fetchurl {
+    # Sourced from http://freemusicarchive.org/music/Blue_Wave_Theory/Surf_Music_Month_Challenge/Skyhawk_Beach_fade_in
+    # License: http://creativecommons.org/licenses/by-sa/4.0/
+
+    name = "Blue_Wave_Theory-Skyhawk_Beach.mp3";
+    url = "https://files.freemusicarchive.org/storage-freemusicarchive-org/music/ccCommunity/Blue_Wave_Theory/Surf_Music_Month_Challenge/Blue_Wave_Theory_-_04_-_Skyhawk_Beach.mp3";
+    sha256 = "0xw417bxkx4gqqy139bb21yldi37xx8xjfxrwaqa0gyw19dl6mgp";
+  };
+in {
+  name = "mpdscheduler";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ aberDerBart ];
+  };
+
+  nodes = {
+    mpdWithSchedulerHost = { config, pkgs, ... }: {
+      boot.kernelModules = [ "snd-dummy" ];
+      sound.enable = true;
+      services.mpd = {
+        enable = true;
+        extraConfig = ''
+          audio_output {
+            type "alsa"
+            name "alsa"
+            mixer_type "null"
+          }
+          follow_outside_symlinks "yes"
+
+          log_level "verbose"
+        '';
+      };
+      # systemd.services.musicService = musicService {};
+      systemd.tmpfiles.rules = [ "L /var/lib/mpd/music/skyhawk_beach.mp3 - - - - ${track}" ];
+      services.mpdscheduler = {
+        enable = true;
+        fadeTime = 0;
+      };
+
+      environment.systemPackages = with pkgs; [
+        mpc_cli
+      ];
+
+      networking.firewall.allowedTCPPorts = [ 6600 ];
+    };
+
+    mpdOnlyHost = { config, pkgs, ... }: {
+      boot.kernelModules = [ "snd-dummy" ];
+      sound.enable = true;
+      services.mpd = {
+        enable = true;
+        network.listenAddress = "any";
+      };
+
+      environment.systemPackages = with pkgs; [
+        mpc_cli
+      ];
+
+      networking.firewall.allowedTCPPorts = [ 6600 ];
+    };
+
+    mpdschedulerHost = { config, pkgs, ... }: {
+      services.mpdscheduler = {
+        enable = true;
+        host = "mpdOnlyHost";
+        additionalChannels = false;
+      };
+    };
+  };
+
+  testScript = ''
+    mpc = "${pkgs.mpc_cli}/bin/mpc --wait"
+
+    with subtest("Mpdscheduler running on the same machine, additionalChannels=true"):
+        h = mpdWithSchedulerHost
+
+        h.wait_for_unit("mpdscheduler.service")
+        h.wait_for_unit("systemd-tmpfiles-setup.service")
+
+        h.succeed(f"{mpc} update")
+
+        # add a song to the playlist so mpd can play
+        h.succeed(f"{mpc} listall | mpc add")
+
+        # Check we succeeded adding audio tracks to the playlist
+        _, added_tracks = h.execute(f"{mpc} playlist")
+        # assert len(added_tracks.splitlines()) == 0
+
+        # test alarm
+        h.succeed(f"{mpc} sendmessage scheduler 'alarm +0'")
+        # wait for mpdscheduler to do its work
+        time.sleep(0.1)
+        _, output = h.execute(f"{mpc} status")
+        # Assure audio track is playing
+        assert "playing" in output
+
+        # test sleep
+        h.succeed(f"{mpc} sendmessage scheduler 'sleep +0'")
+        # wait for mpdscheduler to do its work
+        time.sleep(0.1)
+        _, output = h.execute(f"{mpc} status")
+        # Assure audio track is paused
+        assert "paused" in output
+
+        # test additional channels
+        h.succeed(f"{mpc} sendmessage alarm +1")
+        h.succeed(f"{mpc} sendmessage sleep +1")
+        h.succeed(f"{mpc} sendmessage cancel 1")
+        h.succeed(f"{mpc} sendmessage cancel 0")
+
+    with subtest("Mpdscheduler on different machine, additionalChannels=false"):
+        h = mpdOnlyHost
+
+        h.wait_for_unit("mpd.service")
+        mpdschedulerHost.wait_for_unit("mpdscheduler.service")
+
+        # test scheduler channel to be available
+        h.succeed(f"{mpc} sendmessage scheduler 'alarm +1'")
+
+        # test additional channels not to be available
+        h.fail(f"{mpc} sendmessage alarm +1")
+        h.fail(f"{mpc} sendmessage sleep +1")
+        h.fail(f"{mpc} sendmessage cancel 0")
+
+        # cancel pending alarm
+        h.succeed(f"{mpc} sendmessage scheduler 'cancel 0'")
+  '';
+})
+
