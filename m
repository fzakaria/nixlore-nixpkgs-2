From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {id3lib,game-music-emu,mpd,a52dec,yabai,handbrake,cmus}: fix on aarch64-darwin
Date: Sat, 25 Sep 2021 19:18:40 +0000
Message-ID: <137942.c927170833@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942#issuecomment-927170833
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the VideoToolbox dependency was present before b725cd70c941c2d1754f48a3a4a75e1f6111b826, so I guess this is a case of the updated version depending on things that aren't in the old headers we use for `x86_64-darwin`. Maybe we could drop VideoToolbox support for non-Apple Silicon? That's not very satisfying though.

@risicle Could you check if it works with this (possibly evil, this doesn't seem to be done in-tree at present) change?

```patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aca7715bc5a..ab9c66af554 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25580,7 +25580,8 @@ with pkgs;
   lxdvdrip = callPackage ../applications/video/lxdvdrip { };
 
   handbrake = callPackage ../applications/video/handbrake {
-    inherit (darwin.apple_sdk.frameworks) AudioToolbox Foundation VideoToolbox;
+    inherit (darwin.apple_sdk.frameworks) AudioToolbox Foundation;
+    inherit (darwin.apple_sdk_11_0.frameworks) VideoToolbox;
     inherit (darwin) libobjc;
   };
 
```
