From: "Jonas Grosse-Holz" <aber@der-b.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mpd: fix not properly testing for songs to be in the playlist
Date: Tue, 08 Sep 2020 13:46:21 +0000
Message-ID: <97449.patch.781d2c2f1e8b@nixpkgs.nixlore.dev>
In-Reply-To: <97449@nixpkgs.nixlore.dev>
References: <97449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97449/commits/781d2c2f1e8b509d3083b3e27d4a8d9712f08101
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index 60aef586ad5c..76732c882bda 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -105,7 +105,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
         for track in tracks.splitlines():
             server.succeed(f"{mpc} add {track}")
 
-        _, added_tracks = server.execute(f"{mpc} listall")
+        _, added_tracks = server.execute(f"{mpc} playlist")
 
         # Check we succeeded adding audio tracks to the playlist
         assert len(added_tracks.splitlines()) > 0
