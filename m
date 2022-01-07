From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixosTests.mpd: slight refactor
Date: Fri, 07 Jan 2022 23:21:30 +0000
Message-ID: <153916.patch.a37a2c750b99@nixpkgs.nixlore.dev>
In-Reply-To: <153916@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916/commits/a37a2c750b9964d23266817762af56cc647c3a3b
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpd.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index 3ec118f27233..525a4ad979ed 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -97,17 +97,18 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
 
   testScript = ''
     mpc = "${pkgs.mpc-cli}/bin/mpc --wait"
+    start_all()
 
     # Connects to the given server and attempts to play a tune.
     def play_some_music(server):
         server.wait_for_unit("mpd.service")
         server.succeed(f"{mpc} update")
-        _, tracks = server.execute(f"{mpc} ls")
+        tracks = server.succeed(f"{mpc} ls")
 
         for track in tracks.splitlines():
             server.succeed(f"{mpc} add {track}")
 
-        _, added_tracks = server.execute(f"{mpc} playlist")
+        added_tracks = server.succeed(f"{mpc} playlist")
 
         # Check we succeeded adding audio tracks to the playlist
         assert len(added_tracks.splitlines()) > 0
@@ -115,7 +116,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
         with server.record_audio(server.name):
             server.succeed(f"{mpc} play")
 
-            _, output = server.execute(f"{mpc} status")
+            output = server.succeed(f"{mpc} status")
             # Assure audio track is playing
             assert "playing" in output
 
