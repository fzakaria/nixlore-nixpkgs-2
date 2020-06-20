From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] Add to README.md, redo the table in Markdown
Date: Sat, 20 Jun 2020 11:11:57 +0000
Message-ID: <91160.patch.80ad9d8b661c@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/80ad9d8b661c2ae9e8b72e226a82d7ecb6c40c08
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md  | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 README.org | 47 -----------------------------------------
 2 files changed, 61 insertions(+), 47 deletions(-)
 create mode 100644 README.md
 delete mode 100644 README.org

diff --git a/README.md b/README.md
new file mode 100644
index 000000000000..251ff0b47117
--- /dev/null
+++ b/README.md
@@ -0,0 +1,61 @@
+NixOS profiles covering hardware quirks.
+
+## Setup
+
+Add and update `nixos-hardware` channel:
+
+```
+$ sudo nix-channel --add https://github.com/NixOS/nixos-hardware/archive/master.tar.gz nixos-hardware
+$ sudo nix-channel --update nixos-hardware
+```
+
+Then import an appropriate profile path from the table below. For example, to
+enable ThinkPad X220 profile, your `imports` in `/etc/nixos/configuration.nix`
+should look like:
+
+```
+imports = [
+  <nixos-hardware/lenovo/thinkpad/x220>
+  ./hardware-configuration.nix
+];
+```
+
+## Profiles
+
+| Model                             | Path                                       |
+| --------------------------------- | ------------------------------------------ |
+| [Acer Aspire 4810T][]             | `<nixos-hardware/acer/aspire/4810t>`       |
+| Airis N990                        | `<nixos-hardware/airis/n990>`              |
+| Apple MacBook Air 4,X             | `<nixos-hardware/apple/macbook-air/4>`     |
+| Apple MacBook Air 6,X             | `<nixos-hardware/apple/macbook-air/6>`     |
+| [Apple MacBook Pro 10,1][]        | `<nixos-hardware/apple/macbook-pro/10-1>`  |
+| Apple MacBook Pro 12,1            | `<nixos-hardware/apple/macbook-pro/12-1>`  |
+| [Dell XPS 15 9550][]              | `<nixos-hardware/dell/xps/15-9550>`        |
+| [Inverse Path USB armory][]       | `<nixos-hardware/inversepath/usbarmory>`   |
+| Lenovo IdeaPad Z510               | `<nixos-hardware/lenovo/ideapad/z510>`     |
+| Lenovo ThinkPad T410              | `<nixos-hardware/lenovo/thinkpad/t410>`    |
+| Lenovo ThinkPad T440p             | `<nixos-hardware/lenovo/thinkpad/t440p>`   |
+| Lenovo ThinkPad T460s             | `<nixos-hardware/lenovo/thinkpad/t460s>`   |
+| Lenovo ThinkPad X140e             | `<nixos-hardware/lenovo/thinkpad/x140e>`   |
+| Lenovo ThinkPad X220              | `<nixos-hardware/lenovo/thinkpad/x220>`    |
+| Lenovo ThinkPad X230              | `<nixos-hardware/lenovo/thinkpad/x230>`    |
+| Lenovo ThinkPad X250              | `<nixos-hardware/lenovo/thinkpad/x250>`    |
+| Lenovo ThinkPad X270              | `<nixos-hardware/lenovo/thinkpad/x270>`    |
+| [Microsoft Surface Pro 3][]       | `<nixos-hardware/microsoft/surface-pro/3>` |
+| PC Engines APU                    | `<nixos-hardware/pcengines/apu>`           |
+| [Raspberry Pi 2][]                | `<nixos-hardware/raspberry-pi/2>`          |
+| [Samsung Series 9 NP900X3C][]     | `<nixos-hardware/samsung/np900x3c>`        |
+| [Purism Librem 13v3][]            | `<nixos-hardware/purism/librem/13v3>`      |
+| Supermicro A1SRi-2758F            | `<nixos-hardware/supermicro/a1sri-2758f>`  |
+| Supermicro X10SLL-F               | `<nixos-hardware/supermicro/x10sll-f>`     |
+| [Toshiba Chromebook 2 `swanky`][] | `<nixos-hardware/toshiba/swanky>`          |
+
+[Acer Aspire 4810T]: acer/aspire/4810t
+[Apple MacBook Pro 10,1]: apple/macbook-pro/10-1
+[Dell XPS 15 9550]: dell/xps/15-9550
+[Inverse Path USB armory]: inversepath/usbarmory
+[Microsoft Surface Pro 3]: microsoft/surface-pro/3
+[Raspberry Pi 2]: raspberry-pi/2
+[Samsung Series 9 NP900X3C]: samsung/np900x3c
+[Purism Librem 13v3]: purism/librem/13v3
+[Toshiba Chromebook 2 `swanky`]: toshiba/swanky
diff --git a/README.org b/README.org
deleted file mode 100644
index 1ed22eeb5cd4..000000000000
--- a/README.org
+++ /dev/null
@@ -1,47 +0,0 @@
-NixOS profiles covering hardware quirks.
-
-** Setup
-
-Add and update ~nixos-hardware~ channel:
-
-  : $ sudo nix-channel --add https://github.com/NixOS/nixos-hardware/archive/master.tar.gz nixos-hardware
-  : $ sudo nix-channel --update nixos-hardware
-
-Then import an appropriate profile path from the table below. For example, to
-enable ThinkPad X220 profile, your ~imports~ in ~/etc/nixos/configuration.nix~
-should look like:
-
-  : imports = [ <nixos-hardware/lenovo/thinkpad/x220> ./hardware-configuration.nix ];
-
-** Profiles
-
-|-----------------------------+-----------------------------------------------|
-| Model                       | Path                                          |
-|-----------------------------+-----------------------------------------------|
-| [[file:acer/aspire/4810t][Acer Aspire 4810T]]           | ~<nixos-hardware/acer/aspire/4810t>~          |
-| Airis N990                  | ~<nixos-hardware/airis/n990>~                 |
-| Apple MacBook Air 4,X       | ~<nixos-hardware/apple/macbook-air/4>~        |
-| Apple MacBook Air 6,X       | ~<nixos-hardware/apple/macbook-air/6>~        |
-| [[file:apple/macbook-pro/10-1][Apple MacBook Pro 10,1]]      | ~<nixos-hardware/apple/macbook-pro/10-1>~     |
-| [[file:apple/macbook-pro/11-5][Apple MacBook Pro 11,5]]      | ~<nixos-hardware/apple/macbook-pro/11-5>~     |
-| Apple MacBook Pro 12,1      | ~<nixos-hardware/apple/macbook-pro/12-1>~     |
-| [[file:dell/xps/15-9550][Dell XPS 15 9550]]            | ~<nixos-hardware/dell/xps/15-9550>~           |
-| [[file:inversepath/usbarmory][Inverse Path USB armory]]     | ~<nixos-hardware/inversepath/usbarmory>~      |
-| Lenovo IdeaPad Z510         | ~<nixos-hardware/lenovo/ideapad/z510>~        |
-| Lenovo ThinkPad T410        | ~<nixos-hardware/lenovo/thinkpad/t410>~       |
-| Lenovo ThinkPad T440p       | ~<nixos-hardware/lenovo/thinkpad/t440p>~      |
-| Lenovo ThinkPad T460s       | ~<nixos-hardware/lenovo/thinkpad/t460s>~      |
-| Lenovo ThinkPad X140e       | ~<nixos-hardware/lenovo/thinkpad/x140e>~      |
-| Lenovo ThinkPad X220        | ~<nixos-hardware/lenovo/thinkpad/x220>~       |
-| Lenovo ThinkPad X230        | ~<nixos-hardware/lenovo/thinkpad/x230>~       |
-| Lenovo ThinkPad X250        | ~<nixos-hardware/lenovo/thinkpad/x250>~       |
-| Lenovo ThinkPad X270        | ~<nixos-hardware/lenovo/thinkpad/x270>~       |
-| [[file:lenovo/thinkpad/x1/6th-gen][Lenovo ThinkPad X1 6th gen.]] | ~<nixos-hardware/lenovo/thinkpad/x1/6th-gen>~ |
-| [[file:microsoft/surface-pro/3][Microsoft Surface Pro 3]]     | ~<nixos-hardware/microsoft/surface-pro/3>~    |
-| PC Engines APU              | ~<nixos-hardware/pcengines/apu>~              |
-| [[file:raspberry-pi/2][Raspberry Pi 2]]              | ~<nixos-hardware/raspberry-pi/2>~             |
-| [[file:samsung/np900x3c][Samsung Series 9 NP900X3C]]   | ~<nixos-hardware/samsung/np900x3c>~           |
-| [[file:purism/librem/13v3][Purism Librem 13v3]]          | ~<nixos-hardware/purism/librem/13v3>~         |
-| Supermicro A1SRi-2758F      | ~<nixos-hardware/supermicro/a1sri-2758f>~     |
-| Supermicro X10SLL-F         | ~<nixos-hardware/supermicro/x10sll-f>~        |
-|-----------------------------+-----------------------------------------------|
