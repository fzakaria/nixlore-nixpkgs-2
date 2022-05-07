From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts-cjk: does not display correctly since #166600
Date: Sat, 07 May 2022 17:23:27 +0000
Message-ID: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since #166600 `noto-fonts-cjk` no longer displays CJK text in Discord (old electron) and sometimes Element (happened, can't reproduce anymore, probably some cache)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a recent `nixos-unstable` with #166600 in it.
2. `nix-shell -p discord --run discord`
3. Sign in
4. Send some CJK characters like `饼干是书呆子，但很棒` (friend sent that, not my words)

### Expected behavior
I expected the text to render. It displayed as missing character boxes.

### Screenshots

###### Discord (electron)
![A screenshot of a discord message with broken text rendering and other details censored out](https://user-images.githubusercontent.com/25263210/167264791-fb7db9af-7030-4bf7-829e-03510fb14ca2.png)
###### Dunst (not)
![A screenshot of a dunst notification with the correct rendering, also some stuff censored out](https://user-images.githubusercontent.com/25263210/167264792-6299df68-e91d-45e3-bd69-d37c66b1d5d2.png)

### Additional context
Reverting #166600 fixes this so I've done that although I recognize that's probably not great to have in master.

I have a bunch of GNOME commits reverted in my tree so I hope it isn't that. It shouldn't be since electron doesn't touch GNOME I think..? Maybe GTK? I guess we'll see if anyone can reproduce.

### Notify maintainers
@Mathnerd314 @midchildan @emilazy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
ckie@cookiemonster ~/git/nixpkgs -> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.36, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220428_4bb111c`
 - nixpkgs: `/run/current-system/sw/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171976
