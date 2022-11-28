From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "Launch signal-desktop in background, pipe stdout to log file to avoid crash"
Date: Mon, 28 Nov 2022 14:14:44 +0000
Message-ID: <203456.patch.3ff61b60949d@nixpkgs.nixlore.dev>
In-Reply-To: <203456@nixpkgs.nixlore.dev>
References: <203456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203456/commits/3ff61b60949d7480a0200cd79eaaa565d23a695b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ca3bf6506aa4915ce2102dc92c0d3474b6434dc9.

We should not write to /tmp since /tmp is world-writeable.
---
 .../networking/instant-messengers/signal-desktop/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index ff80249678c5..3e0dc4695bb0 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -114,10 +114,7 @@ stdenv.mkDerivation rec {
 
     # Fix the desktop link
     substituteInPlace $out/share/applications/signal-desktop.desktop \
-      --replace /opt/Signal/signal-desktop "$out/bin/signal-desktop --start-in-tray"
-    # Fix end of command - redirect stdout
-    substituteInPlace $out/share/applications/signal-desktop.desktop \
-      --replace "%U" "> /tmp/signal-desktop.log %U"
+      --replace /opt/Signal/signal-desktop $out/bin/signal-desktop
 
     autoPatchelf --no-recurse -- $out/lib/Signal/
     patchelf --add-needed ${libpulseaudio}/lib/libpulse.so $out/lib/Signal/resources/app.asar.unpacked/node_modules/ringrtc/build/linux/libringrtc-x64.node
