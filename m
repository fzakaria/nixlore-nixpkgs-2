From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ecwolf` crashes if you try to load a pk3 that contains maps
Date: Sun, 23 Oct 2022 23:59:15 +0000
Message-ID: <197458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197458
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ecwolf` crashes if you try to load a [pk3 file](https://maniacsvault.net/ecwolf/wiki/Data_Container_Formats) that contains maps.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make sure that you’re able to run the registered version of Wolfenstein 3D ([WL6](https://maniacsvault.net/ecwolf/wiki/Game_data)) in ECWolf.
2. Download [the ECWolf Tech Demo (`techdemo12.zip`)](https://maniacsvault.net/ecwolf/download.php#techdemo).
3. Extract `techdemo12.pk3` from `techdemo12.zip`.
4. Run `ecwolf <path-to-techdemo12.pk3>`
5. If the “IWAD” selector appears, choose “Wolfenstein 3D (*.WL6)”.

### Expected behavior
A new window with the “To be replaced with console…” screen appears. The game continues past that screen.

### Additional context
Here’s what ECWolf outputs when it crashes:
```console
$ ecwolf techdemo12.pk3
ReadConfig: Reading the Configuration.
IWad: Selecting base game data.
W_Init: Init WADfiles.
 adding /nix/store/7pqhqd9dcsilbxy44dk0v98lqpxiqddl-ecwolf-1.3.3/share/ecwolf/ecwolf.pk3, 72 lumps
 adding ./AUDIOT.WL6, 288 lumps
 adding ./GAMEMAPS.WL6, 120 lumps
 adding ./VGAGRAPH.WL6, 149 lumps
 adding ./VSWAP.WL6, 588 lumps
 adding techdemo12.pk3, 1685 lumps
InitGame: Setting up the game...
mapinfo.txt:4:1:Warning: Unknown gameinfo property 'signoncolors'.
mapinfo.txt:16:1:Warning: Unknown gameinfo property 'creditpage'.
mapinfo.txt:17:1:Warning: Unknown gameinfo property 'pagetime'.
VL_ReadPalette: Setting up the Palette...
ClassDef: Loading actor definitions.
S_Init: Reading SNDINFO defintions.
S_Init: Reading SNDSEQ defintions.
US_Startup: Starting the User Manager.
latchcfg.txt:0:0:Warning: Utilizing temporary status bar configuration script.
CreateMenus: Preparing the menu system...
double free or corruption (!prev)
Aborted (core dumped)
$ 
```
I wasn’t able to reproduce this bug in an Ubuntu VM using [an ECWolf package from the ECWolf project itself](https://maniacsvault.net/ecwolf/download.php).

### Notify maintainers

@svanderburg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.3737.3933d8bb912`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197458
