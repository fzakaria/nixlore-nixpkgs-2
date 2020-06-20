From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware: adjust readme to the new location
Date: Sat, 20 Jun 2020 12:40:50 +0000
Message-ID: <91166.patch.02dbde2c9b84@nixpkgs.nixlore.dev>
In-Reply-To: <91166@nixpkgs.nixlore.dev>
References: <91166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91166/commits/02dbde2c9b8404fd28cb2c46c6b1e595d8e0d36d
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use `"${pkgs.path}/nixos/hardware/…"` first, but that cause
the module system to go into an infinite recursion.

Ideally we’d have something akin to `modulesPath` (`hardwarePath`?) or
something more general so that we don’t have to depend on
`NIX_PATH` (which is wrong in some circumstances).
---
 nixos/hardware/README.md | 125 +++++++++++++++++++--------------------
 1 file changed, 60 insertions(+), 65 deletions(-)

diff --git a/nixos/hardware/README.md b/nixos/hardware/README.md
index 1dff0a8daad1..0778e8059ac8 100644
--- a/nixos/hardware/README.md
+++ b/nixos/hardware/README.md
@@ -2,20 +2,15 @@ NixOS profiles covering hardware quirks.
 
 ## Setup
 
-Add and update `nixos-hardware` channel:
-
-```
-$ sudo nix-channel --add https://github.com/NixOS/nixos-hardware/archive/master.tar.gz nixos-hardware
-$ sudo nix-channel --update
-```
-
-Then import an appropriate profile path from the table below. For example, to
+Then import an appropriate profile path from the table below, using `pkgs.path`. For example, to
 enable ThinkPad X220 profile, your `imports` in `/etc/nixos/configuration.nix`
 should look like:
 
 ```
+{ pkgs, config ... }:
+
 imports = [
-  <nixos-hardware/lenovo/thinkpad/x220>
+  "<nixpkgs/nixos/hardware/lenovo/thinkpad/x220>
   ./hardware-configuration.nix
 ];
 ```
@@ -26,62 +21,62 @@ See code for all available configurations.
 
 | Model                             | Path                                               |
 | --------------------------------- | -------------------------------------------------- |
-| [Acer Aspire 4810T][]             | `<nixos-hardware/acer/aspire/4810t>`               |
-| Airis N990                        | `<nixos-hardware/airis/n990>`                      |
-| Apple MacBook Air 3,X             | `<nixos-hardware/apple/macbook-air/3>`             |
-| Apple MacBook Air 4,X             | `<nixos-hardware/apple/macbook-air/4>`             |
-| Apple MacBook Air 6,X             | `<nixos-hardware/apple/macbook-air/6>`             |
-| [Apple MacBook Pro 10,1][]        | `<nixos-hardware/apple/macbook-pro/10-1>`          |
-| Apple MacBook Pro 12,1            | `<nixos-hardware/apple/macbook-pro/12-1>`          |
-| BeagleBoard PocketBeagle          | `<nixos-hardware/beagleboard/pocketbeagle>`        |
-| Dell Latitude 3480                | `<nixos-hardware/dell/latitude/3480>`              |
-| [Dell XPS E7240][]                | `<nixos-hardware/dell/e7240>`                      |
-| [Dell XPS 13 7390][]              | `<nixos-hardware/dell/xps/13-7390>`                |
-| [Dell XPS 13 9360][]              | `<nixos-hardware/dell/xps/13-9360>`                |
-| [Dell XPS 13 9370][]              | `<nixos-hardware/dell/xps/13-9370>`                |
-| [Dell XPS 13 9380][]              | `<nixos-hardware/dell/xps/13-9380>`                |
-| [Dell XPS 15 7590][]              | `<nixos-hardware/dell/xps/15-7590>`                |
-| [Dell XPS 15 9550][]              | `<nixos-hardware/dell/xps/15-9550>`                |
-| [Dell XPS 15 9560][]              | `<nixos-hardware/dell/xps/15-9560>`                |
-| [Dell XPS 15 9560, intel only][]  | `<nixos-hardware/dell/xps/15-9560/intel>`          |
-| [Dell XPS 15 9560, nvidia only][] | `<nixos-hardware/dell/xps/15-9560/nvidia>`         |
-| [Google Pixelbook][]              | `<nixos-hardware/google/pixelbook>`                |
-| [Inverse Path USB armory][]       | `<nixos-hardware/inversepath/usbarmory>`           |
-| Lenovo IdeaPad Z510               | `<nixos-hardware/lenovo/ideapad/z510>`             |
-| Lenovo ThinkPad E495              | `<nixos-hardware/lenovo/thinkpad/e495>`            |
-| Lenovo ThinkPad L13               | `<nixos-hardware/lenovo/thinkpad/l13>`             |
-| Lenovo ThinkPad P53               | `<nixos-hardware/lenovo/thinkpad/p53>`             |
-| Lenovo ThinkPad T410              | `<nixos-hardware/lenovo/thinkpad/t410>`            |
-| Lenovo ThinkPad T420              | `<nixos-hardware/lenovo/thinkpad/t420>`            |
-| Lenovo ThinkPad T430              | `<nixos-hardware/lenovo/thinkpad/t430>`            |
-| Lenovo ThinkPad T440s             | `<nixos-hardware/lenovo/thinkpad/t440s>`           |
-| Lenovo ThinkPad T440p             | `<nixos-hardware/lenovo/thinkpad/t440p>`           |
-| Lenovo ThinkPad T450s             | `<nixos-hardware/lenovo/thinkpad/t450s>`           |
-| Lenovo ThinkPad T460s             | `<nixos-hardware/lenovo/thinkpad/t460s>`           |
-| Lenovo ThinkPad T470s             | `<nixos-hardware/lenovo/thinkpad/t470s>`           |
-| Lenovo ThinkPad T480s             | `<nixos-hardware/lenovo/thinkpad/t480s>`           |
-| Lenovo ThinkPad T490              | `<nixos-hardware/lenovo/thinkpad/t490>`            |
-| Lenovo ThinkPad T495              | `<nixos-hardware/lenovo/thinkpad/t495>`            |
-| Lenovo ThinkPad X140e             | `<nixos-hardware/lenovo/thinkpad/x140e>`           |
-| Lenovo ThinkPad X220              | `<nixos-hardware/lenovo/thinkpad/x220>`            |
-| Lenovo ThinkPad X230              | `<nixos-hardware/lenovo/thinkpad/x230>`            |
-| Lenovo ThinkPad X250              | `<nixos-hardware/lenovo/thinkpad/x250>`            |
-| [Lenovo ThinkPad X260][]          | `<nixos-hardware/lenovo/thinkpad/x260>`            |
-| Lenovo ThinkPad X270              | `<nixos-hardware/lenovo/thinkpad/x270>`            |
-| Lenovo ThinkPad X280              | `<nixos-hardware/lenovo/thinkpad/x280>`            |
-| [Lenovo ThinkPad X1 (6th Gen)][]  | `<nixos-hardware/lenovo/thinkpad/x1/6th-gen>`      |
-| [Lenovo ThinkPad X1 (7th Gen)][]  | `<nixos-hardware/lenovo/thinkpad/x1/7th-gen>`      |
-| Lenovo ThinkPad X1 Extreme Gen 2  | `<nixos-hardware/lenovo/thinkpad/x1-extreme/gen2>` |
-| [Microsoft Surface Pro 3][]       | `<nixos-hardware/microsoft/surface-pro/3>`         |
-| PC Engines APU                    | `<nixos-hardware/pcengines/apu>`                   |
-| [Raspberry Pi 2][]                | `<nixos-hardware/raspberry-pi/2>`                  |
-| [Samsung Series 9 NP900X3C][]     | `<nixos-hardware/samsung/np900x3c>`                |
-| [Purism Librem 13v3][]            | `<nixos-hardware/purism/librem/13v3>`              |
-| [Purism Librem 15v3][]            | `<nixos-hardware/purism/librem/15v3>`              |
-| Supermicro A1SRi-2758F            | `<nixos-hardware/supermicro/a1sri-2758f>`          |
-| Supermicro X10SLL-F               | `<nixos-hardware/supermicro/x10sll-f>`             |
-| [Toshiba Chromebook 2 `swanky`][] | `<nixos-hardware/toshiba/swanky>`                  |
-| [Tuxedo InfinityBook v4][]        | `<nixos-hardware/tuxedo/infinitybook/v4>`          |
+| [Acer Aspire 4810T][]             | `<nixpkgs/nixos/hardware/acer/aspire/4810t>`               |
+| Airis N990                        | `<nixpkgs/nixos/hardware/airis/n990>`                      |
+| Apple MacBook Air 3,X             | `<nixpkgs/nixos/hardware/apple/macbook-air/3>`             |
+| Apple MacBook Air 4,X             | `<nixpkgs/nixos/hardware/apple/macbook-air/4>`             |
+| Apple MacBook Air 6,X             | `<nixpkgs/nixos/hardware/apple/macbook-air/6>`             |
+| [Apple MacBook Pro 10,1][]        | `<nixpkgs/nixos/hardware/apple/macbook-pro/10-1>`          |
+| Apple MacBook Pro 12,1            | `<nixpkgs/nixos/hardware/apple/macbook-pro/12-1>`          |
+| BeagleBoard PocketBeagle          | `<nixpkgs/nixos/hardware/beagleboard/pocketbeagle>`        |
+| Dell Latitude 3480                | `<nixpkgs/nixos/hardware/dell/latitude/3480>`              |
+| [Dell XPS E7240][]                | `<nixpkgs/nixos/hardware/dell/e7240>`                      |
+| [Dell XPS 13 7390][]              | `<nixpkgs/nixos/hardware/dell/xps/13-7390>`                |
+| [Dell XPS 13 9360][]              | `<nixpkgs/nixos/hardware/dell/xps/13-9360>`                |
+| [Dell XPS 13 9370][]              | `<nixpkgs/nixos/hardware/dell/xps/13-9370>`                |
+| [Dell XPS 13 9380][]              | `<nixpkgs/nixos/hardware/dell/xps/13-9380>`                |
+| [Dell XPS 15 7590][]              | `<nixpkgs/nixos/hardware/dell/xps/15-7590>`                |
+| [Dell XPS 15 9550][]              | `<nixpkgs/nixos/hardware/dell/xps/15-9550>`                |
+| [Dell XPS 15 9560][]              | `<nixpkgs/nixos/hardware/dell/xps/15-9560>`                |
+| [Dell XPS 15 9560, intel only][]  | `<nixpkgs/nixos/hardware/dell/xps/15-9560/intel>`          |
+| [Dell XPS 15 9560, nvidia only][] | `<nixpkgs/nixos/hardware/dell/xps/15-9560/nvidia>`         |
+| [Google Pixelbook][]              | `<nixpkgs/nixos/hardware/google/pixelbook>`                |
+| [Inverse Path USB armory][]       | `<nixpkgs/nixos/hardware/inversepath/usbarmory>`           |
+| Lenovo IdeaPad Z510               | `<nixpkgs/nixos/hardware/lenovo/ideapad/z510>`             |
+| Lenovo ThinkPad E495              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/e495>`            |
+| Lenovo ThinkPad L13               | `<nixpkgs/nixos/hardware/lenovo/thinkpad/l13>`             |
+| Lenovo ThinkPad P53               | `<nixpkgs/nixos/hardware/lenovo/thinkpad/p53>`             |
+| Lenovo ThinkPad T410              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t410>`            |
+| Lenovo ThinkPad T420              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t420>`            |
+| Lenovo ThinkPad T430              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t430>`            |
+| Lenovo ThinkPad T440s             | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t440s>`           |
+| Lenovo ThinkPad T440p             | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t440p>`           |
+| Lenovo ThinkPad T450s             | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t450s>`           |
+| Lenovo ThinkPad T460s             | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t460s>`           |
+| Lenovo ThinkPad T470s             | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t470s>`           |
+| Lenovo ThinkPad T480s             | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t480s>`           |
+| Lenovo ThinkPad T490              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t490>`            |
+| Lenovo ThinkPad T495              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/t495>`            |
+| Lenovo ThinkPad X140e             | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x140e>`           |
+| Lenovo ThinkPad X220              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x220>`            |
+| Lenovo ThinkPad X230              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x230>`            |
+| Lenovo ThinkPad X250              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x250>`            |
+| [Lenovo ThinkPad X260][]          | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x260>`            |
+| Lenovo ThinkPad X270              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x270>`            |
+| Lenovo ThinkPad X280              | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x280>`            |
+| [Lenovo ThinkPad X1 (6th Gen)][]  | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x1/6th-gen>`      |
+| [Lenovo ThinkPad X1 (7th Gen)][]  | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x1/7th-gen>`      |
+| Lenovo ThinkPad X1 Extreme Gen 2  | `<nixpkgs/nixos/hardware/lenovo/thinkpad/x1-extreme/gen2>` |
+| [Microsoft Surface Pro 3][]       | `<nixpkgs/nixos/hardware/microsoft/surface-pro/3>`         |
+| PC Engines APU                    | `<nixpkgs/nixos/hardware/pcengines/apu>`                   |
+| [Raspberry Pi 2][]                | `<nixpkgs/nixos/hardware/raspberry-pi/2>`                  |
+| [Samsung Series 9 NP900X3C][]     | `<nixpkgs/nixos/hardware/samsung/np900x3c>`                |
+| [Purism Librem 13v3][]            | `<nixpkgs/nixos/hardware/purism/librem/13v3>`              |
+| [Purism Librem 15v3][]            | `<nixpkgs/nixos/hardware/purism/librem/15v3>`              |
+| Supermicro A1SRi-2758F            | `<nixpkgs/nixos/hardware/supermicro/a1sri-2758f>`          |
+| Supermicro X10SLL-F               | `<nixpkgs/nixos/hardware/supermicro/x10sll-f>`             |
+| [Toshiba Chromebook 2 `swanky`][] | `<nixpkgs/nixos/hardware/toshiba/swanky>`                  |
+| [Tuxedo InfinityBook v4][]        | `<nixpkgs/nixos/hardware/tuxedo/infinitybook/v4>`          |
 
 [Acer Aspire 4810T]: acer/aspire/4810t
 [Apple MacBook Pro 10,1]: apple/macbook-pro/10-1
