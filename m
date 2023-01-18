From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chocolate Doom segfaults if `SDL_SOUNDFONTS` is set
Date: Wed, 18 Jan 2023 20:14:03 +0000
Message-ID: <211444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211444
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you use [the `SDL_SOUNDFONTS` environment variable](https://wiki.libsdl.org/SDL_mixer/Mix_GetSoundFonts) to make Chocolate Doom use a different SoundFont, then Chocolate Doom will crash when changing to a new song.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make sure you have a SoundFont. If you don’t already have one, download [this SoundFont](https://github.com/ZDoom/gzdoom/raw/g4.10.0/soundfont/gzdoom.sf2).
2. Make sure that you have a compatible [IWAD](https://doomwiki.org/wiki/IWAD). If you don’t already have one, dowload [Freedoom: Phase 1+2](https://freedoom.github.io/download.html).
3. Run `nix-shell -p chocolateDoom --run 'env SDL_SOUNDFONTS=<path-to-sf2> chocolate-doom -iwad <path-to-wad>'`
4. Try to start a new game.

### Expected behavior
The first level begins.

### Additional context
`chocolate-doom` segfaults when this happens.

### Notify maintainers

@MP2E

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.1629.2f9fd351ec3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211444
