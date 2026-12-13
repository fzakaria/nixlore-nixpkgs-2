From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3: add freerdp to `passthru.tests`
Date: Sun, 13 Dec 2026 18:18:02 +0000
Message-ID: <601958.patch.e6009e12a8c7@nixpkgs.nixlore.dev>
In-Reply-To: <601958@nixpkgs.nixlore.dev>
References: <601958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601958/commits/e6009e12a8c750ee6d377476b6e5c37ce1205551
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen 2 cases of freerdp breaking on staging due to an SDL update in
the past month:

https://github.com/NixOS/nixpkgs/pull/589212
https://github.com/FreeRDP/FreeRDP/issues/14381
---
 pkgs/by-name/sd/sdl3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index a26e551142b4..ea5a499699f6 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -39,6 +39,7 @@
   wayland-scanner,
   zenity,
   # for passthru.tests
+  freerdp,
   sdl12-compat,
   sdl2-compat,
   sdl3-image,
@@ -253,6 +254,7 @@ stdenv.mkDerivation (finalAttrs: {
       // sdl2-compat.tests
       // {
         inherit
+          freerdp
           sdl12-compat
           sdl2-compat
           sdl3-image
