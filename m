From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing 32 bits library (openal) on Lutris
Date: Tue, 21 Jun 2022 10:55:54 +0000
Message-ID: <178426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178426
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A game ([that one in this case](https://lutris.net/games/va-11-hall-a-cyberpunk-bartender-action/)) seems to need libopenal in a 32 bits version, which isn't present.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the game
2. Launch it
3. The game crashes
4. Check logs

### Additional context
```console
lutris-wrapper: VA-11 Hall-A: Cyberpunk Bartender Action
Started initial process 220 from gamemoderun mangohud /home/wyndon/Games/VA-11 Hall-A - Cyberpunk Bartender Action/game/runner
Start monitoring process.
gamemodeauto: 
gamemodeauto: 
/home/wyndon/Games/VA-11 Hall-A - Cyberpunk Bartender Action/game/runner: error while loading shared libraries: libopenal.so.1: wrong ELF class: ELFCLASS64
Monitored process exited.
Initial process has exited (return code: 32512)
All processes have quit
Exit with return code 32512
```

### Notify maintainers
@Madouura

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220618.e0a4226`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(wyndon): `""`
 - nixpkgs: `/nix/store/3pjivkbv3yvyfv476bg8jfn1zrb703b6-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178426
