From: "Antoine Fontaine" <antoine.fontaine@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unvanquished: fix sdl event overflow
Date: Sun, 05 Jun 2022 00:17:59 +0000
Message-ID: <176319.patch.ec8f9e856d5d@nixpkgs.nixlore.dev>
In-Reply-To: <176319@nixpkgs.nixlore.dev>
References: <176319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176319/commits/ec8f9e856d5d54430dafede96506c20d4834ecdb
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports https://github.com/DaemonEngine/Daemon/pull/624

See https://github.com/DaemonEngine/Daemon/issues/600 for the
corresponding issue
---
 pkgs/games/unvanquished/default.nix           |  2 ++
 .../unvanquished/fix-sdl-event-overflow.patch | 27 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/games/unvanquished/fix-sdl-event-overflow.patch

diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
index 191d8c218070..34571b5d85b1 100644
--- a/pkgs/games/unvanquished/default.nix
+++ b/pkgs/games/unvanquished/default.nix
@@ -98,6 +98,8 @@ in stdenv.mkDerivation rec {
     chmod +w -R daemon/external_deps/linux64-${binary-deps-version}/
   '';
 
+  patches = [ ./fix-sdl-event-overflow.patch ];
+
   nativeBuildInputs = [ cmake unvanquished-binary-deps copyDesktopItems ];
   buildInputs = [
     gmp
diff --git a/pkgs/games/unvanquished/fix-sdl-event-overflow.patch b/pkgs/games/unvanquished/fix-sdl-event-overflow.patch
new file mode 100644
index 000000000000..1559b24ce9b5
--- /dev/null
+++ b/pkgs/games/unvanquished/fix-sdl-event-overflow.patch
@@ -0,0 +1,27 @@
+From 3a978c485f2a7e02c0bc5aeed2c7c4378026cb33 Mon Sep 17 00:00:00 2001
+From: Sam Lantinga <slouken@libsdl.org>
+Date: Fri, 22 Apr 2022 23:34:10 -0700
+Subject: [PATCH] Only center the mouse if we get a mouse event with relative
+ motion
+
+For more information, see the discussion in https://github.com/libsdl-org/SDL/issues/5569
+
+Fixes https://github.com/DaemonEngine/Daemon/issues/600
+---
+ src/engine/sys/sdl_input.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/engine/sys/sdl_input.cpp b/src/engine/sys/sdl_input.cpp
+index 3da0fd3c8..5361cb550 100644
+--- a/daemon/src/engine/sys/sdl_input.cpp
++++ b/daemon/src/engine/sys/sdl_input.cpp
+@@ -1083,7 +1083,7 @@ static void IN_ProcessEvents( bool dropInput )
+ 					{
+ 						Com_QueueEvent( Util::make_unique<Sys::MouseEvent>(e.motion.xrel, e.motion.yrel) );
+ #if defined( __linux__ ) || defined( __BSD__ )
+-						if ( !in_nograb->integer )
++						if ( !in_nograb->integer && ( e.motion.xrel || e.motion.yrel ) )
+ 						{
+ 							// work around X window managers and edge-based workspace flipping
+ 							// - without this, we get LeaveNotify, no mouse button events, EnterNotify;
+
