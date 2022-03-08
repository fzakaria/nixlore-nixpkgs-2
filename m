From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: copy wayland-session from contrib
Date: Tue, 08 Mar 2022 23:21:24 +0000
Message-ID: <163391.patch.090561f18313@nixpkgs.nixlore.dev>
In-Reply-To: <163391@nixpkgs.nixlore.dev>
References: <163391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163391/commits/090561f18313507b3fa5cd62ebd8fcc8400a8c60
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/river/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index b1f80d102d2a..72f3262b074f 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -61,6 +61,17 @@ stdenv.mkDerivation rec {
   */
   installFlags = [ "DESTDIR=$(out)" ];
 
+  postInstall = ''
+    mkdir -p $out/share/wayland-sessions
+    cp contrib/river.desktop $out/share/wayland-sessions/
+  '';
+
+  passthru = {
+    providedSessions = [
+     "river"
+    ];
+  };
+
   meta = with lib; {
     homepage = "https://github.com/ifreund/river";
     description = "A dynamic tiling wayland compositor";
