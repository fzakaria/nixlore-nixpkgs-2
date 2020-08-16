From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vr-video-player: add comment about steam-run
Date: Sun, 16 Aug 2020 22:54:57 +0000
Message-ID: <95627.patch.e56fb9382019@nixpkgs.nixlore.dev>
In-Reply-To: <95627@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627/commits/e56fb9382019e6edc61c3801e54c9778189bd9ea
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vr-video-player/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/vr-video-player/default.nix b/pkgs/applications/video/vr-video-player/default.nix
index fd8d97519448..64df195301e5 100644
--- a/pkgs/applications/video/vr-video-player/default.nix
+++ b/pkgs/applications/video/vr-video-player/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp vr-video-player $out/bin/.vr-video-player
     cp -ar config $out
+
+    # Necessary because it will attempt to launch the SteamVR binary
     makeWrapper ${steam-run}/bin/steam-run $out/bin/vr-video-player \
       --add-flags $out/bin/.vr-video-player
 
