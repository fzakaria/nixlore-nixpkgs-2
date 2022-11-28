From: "prtzl" <matej.blagsic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Launch signal-desktop in background, pipe stdout to log file to avoid crash
Date: Mon, 28 Nov 2022 12:55:41 +0000
Message-ID: <203448.patch.59124e1d7402@nixpkgs.nixlore.dev>
In-Reply-To: <203448@nixpkgs.nixlore.dev>
References: <203448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203448/commits/59124e1d74023feedb0098cbd08795732f53e380
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca3bf6506aa4915ce2102dc92c0d3474b6434dc9)
---
 .../networking/instant-messengers/signal-desktop/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 3e0dc4695bb0..ff80249678c5 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -114,7 +114,10 @@ stdenv.mkDerivation rec {
 
     # Fix the desktop link
     substituteInPlace $out/share/applications/signal-desktop.desktop \
-      --replace /opt/Signal/signal-desktop $out/bin/signal-desktop
+      --replace /opt/Signal/signal-desktop "$out/bin/signal-desktop --start-in-tray"
+    # Fix end of command - redirect stdout
+    substituteInPlace $out/share/applications/signal-desktop.desktop \
+      --replace "%U" "> /tmp/signal-desktop.log %U"
 
     autoPatchelf --no-recurse -- $out/lib/Signal/
     patchelf --add-needed ${libpulseaudio}/lib/libpulse.so $out/lib/Signal/resources/app.asar.unpacked/node_modules/ringrtc/build/linux/libringrtc-x64.node
