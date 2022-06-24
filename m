From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudioFull: pacmd cannot connect to daemon
Date: Fri, 24 Jun 2022 19:17:42 +0000
Message-ID: <177915.c1165862353@nixpkgs.nixlore.dev>
In-Reply-To: <177915@nixpkgs.nixlore.dev>
References: <177915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177915#issuecomment-1165862353
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I removed wrapGAppsHook from pulseaudio's nativeBuildInputs and nixos-rebuild the system. After a reboot, the warning disappeared from pulseaudio's log, and pacmd works fine.
> 
> @Yarny0 Do you mind if I ask about the specific way you removed it?

No problem: I did this in a checkout of nixpkgs (probably nixos-22.05 commit 9ff91ce2e4c5d70551d4c8fd8830931c6c6b26b8, but I'm not sure about the exact commit I used) and rebuild my system with `nixos-rebuild -I nixpkgs=/path/to/local/nixpkgs ...`.  To this end, I simply removed the line that incorporates `wrapGAppsHook` into the pulseaudio build recipe:

```diff
--- i/pkgs/servers/pulseaudio/default.nix
+++ w/pkgs/servers/pulseaudio/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config meson ninja makeWrapper perlPackages.perl perlPackages.XMLParser m4 ]
     ++ lib.optionals stdenv.isLinux [ glib ]
     # gstreamer plugin discovery requires wrapping
-    ++ lib.optional (bluetoothSupport && advancedBluetoothCodecs) wrapGAppsHook;
+    ;
 
   propagatedBuildInputs =
     lib.optionals stdenv.isLinux [ libcap ];
```
