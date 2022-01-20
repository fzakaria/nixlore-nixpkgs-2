From: "Reed Riley" <reed@riley.engineer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Spotify and misc Electron apps under firejail
Date: Thu, 20 Jan 2022 16:22:57 +0000
Message-ID: <155900.patch.4154ef427055@nixpkgs.nixlore.dev>
In-Reply-To: <155900@nixpkgs.nixlore.dev>
References: <155900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155900/commits/4154ef427055bca71e2a29ffc46bbc934e62d55c
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this fixes #153430 and other related issues.

I haven't confirmed if this is a complete fix for `discord` - but I have confirmed that it fixes at least `spotify` and `signal-desktop`.
---
 nixos/modules/programs/firejail.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 8c10d7c4df39..c7742eaae1e4 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -91,6 +91,14 @@ in {
       };
 
     environment.systemPackages = [ pkgs.firejail ] ++ [ wrappedBins ];
+
+    environment.etc."firejail/globals.local" = {
+      text = ''
+        # Fix Spotify, Electron apps, possibly other things.
+        env FONTCONFIG_PATH=/etc/fonts/fonts
+      '';
+      mode = "0644";
+    };
   };
 
   meta.maintainers = with maintainers; [ peterhoeg ];
