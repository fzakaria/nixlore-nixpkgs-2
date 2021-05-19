From: "Benjamin Herr" <git@1d6.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi-retroarch-advanced-launchers: take `lib` arg
Date: Wed, 19 May 2021 04:35:32 +0000
Message-ID: <123624.patch.76a63de3dc16@nixpkgs.nixlore.dev>
In-Reply-To: <123624@nixpkgs.nixlore.dev>
References: <123624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123624/commits/76a63de3dc16035bb3324f3ea6eafab7773e8f20
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was changed to refer to `lib` instead of `stdenv.lib`, but
`lib` was not actually in scope. I don't know what this package is about
or how evaluation got to that point, but this is clearly more correct.
---
 pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix b/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix
index 79dd025cf948..ee97e6f7493c 100644
--- a/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix
+++ b/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix
@@ -1,9 +1,7 @@
-{ stdenv, pkgs, cores, runtimeShell }:
+{ stdenv, pkgs, lib, cores, runtimeShell }:
 
 assert cores != [];
 
-with pkgs.lib;
-
 let
 
   script = exec: ''
