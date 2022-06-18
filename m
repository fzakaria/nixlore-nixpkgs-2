From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: umoria: cannot continue previous characters after restarting the game
Date: Sat, 18 Jun 2022 11:37:36 +0000
Message-ID: <178136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178136
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The newly-added `umoria` game works just fine in principle, but I noticed that after creating a character, saving it, and trying to continue it at a later point, the game prompted me to create a new character instead. The old one would still show up in the end-of-game scores as "saved", but there was no actual save game.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In a local checkout of `nixpkgs` `master`: `nix run .#umoria`
2. Create a character and save with `^X` to save and exit.
3. `nix run .#umoria` again and press a key.

### Expected behavior
After pressing a key I should be shown character I created a before, and be able to continue playing it.

### Additional context
I think I know where the problem originates from: the `scores.dat` file seems to be handled correctly in the wrapper script, but the saved character goes into a separate file, usually `./game.sav` relative to the executable.

I'd like to have a go at this problem myself, as I think I can improve on two points here:
- Make saved characters work/continuable.
- Pass command line args through the wrapper script to the actual executable, if given, as that allows to pass custom options to the `umoria` binary (like a different savefile location), which is not possible at the moment.

### Notify maintainers
@aciceri

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.05 (Quokka), 22.05.20220514.43ff6cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - channels(kenran): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178136
