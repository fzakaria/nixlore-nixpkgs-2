From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixosTests.mpd: check audio is actually playing
Date: Fri, 07 Jan 2022 23:21:29 +0000
Message-ID: <153916.patch.ddde1fcf7bc3@nixpkgs.nixlore.dev>
In-Reply-To: <153916@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916/commits/ddde1fcf7bc3d978dbfc60a8ceea67826c9f8124
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpd.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index 52d9c7fd33a1..3ec118f27233 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -36,10 +36,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
     };
 
     mkServer = { mpd, musicService, }:
-      { boot.kernelModules = [ "snd-dummy" ];
-        sound.enable = true;
+      { sound.enable = true;
         services.mpd = mpd;
         systemd.services.musicService = musicService;
+        virtualisation.audio = true;
       };
   in {
     name = "mpd";
@@ -112,13 +112,17 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
         # Check we succeeded adding audio tracks to the playlist
         assert len(added_tracks.splitlines()) > 0
 
-        server.succeed(f"{mpc} play")
+        with server.record_audio(server.name):
+            server.succeed(f"{mpc} play")
 
-        _, output = server.execute(f"{mpc} status")
-        # Assure audio track is playing
-        assert "playing" in output
+            _, output = server.execute(f"{mpc} status")
+            # Assure audio track is playing
+            assert "playing" in output
 
-        server.succeed(f"{mpc} stop")
+            # Give it some time...
+            server.sleep(1)
+
+            server.succeed(f"{mpc} stop")
 
 
     play_some_music(serverALSA)
