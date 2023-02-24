From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] SDL2: don't depend on mesa
Date: Fri, 24 Feb 2023 18:01:08 +0000
Message-ID: <218058.patch.96b4e6f3eb7f@nixpkgs.nixlore.dev>
In-Reply-To: <218058@nixpkgs.nixlore.dev>
References: <218058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218058/commits/96b4e6f3eb7f2cc46cb2d6e251a486c2ecb016ed
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only needs libdrm AFAICT which mesa also ships but why have things twice?
---
 pkgs/development/libraries/SDL2/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index f601e101660d..fe38d4469081 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -25,7 +25,6 @@
 , wayland-scanner
 , drmSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid
 , libdrm
-, mesa
 , libxkbcommon
 , dbusSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid
 , dbus
@@ -104,7 +103,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional udevSupport udev
     ++ lib.optionals waylandSupport [ wayland wayland-protocols libxkbcommon ]
     ++ lib.optionals x11Support [ libICE libXi libXScrnSaver libXcursor libXinerama libXext libXrandr libXxf86vm ]
-    ++ lib.optionals drmSupport [ libdrm mesa ];
+    ++ lib.optionals drmSupport [ libdrm ];
 
   buildInputs = [ libiconv ]
     ++ dlopenBuildInputs
