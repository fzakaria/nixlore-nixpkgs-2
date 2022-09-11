From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cinnamon.nemo: duplicate right-click menu items
Date: Sun, 11 Sep 2022 14:06:30 +0000
Message-ID: <190781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190781
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Some right-click menu items are repeated twice, for example, if you right click on the desktop, you will see two `Add Desklets`, two `Change Desktop Background`, two `Create a new launcher here...`; if you right click on some images in Nemo, you will see two `Set as Wallpaper...`

Can be reproduced on a clean VM with the most basic [config](https://github.com/bobby285271/test-cinnamon/blob/e767ad00ac0c7e726caedbef003e6fa6627b1fef/flake.nix#L13-L29).

### Expected behavior

No duplicate menu items.

### Screenshots

| https://user-images.githubusercontent.com/20080233/189530025-c3806f6b-f576-4706-a0a3-1efcd1654430.png | https://user-images.githubusercontent.com/20080233/189530171-5e65c70a-c645-47e2-ad6f-dc4db5349bf7.png |
|---|---|

### Additional context

Those items are loaded as nemo_action, you can list them with:
```sh
ls $(nix-build -A cinnamon.nemo)/share/nemo/actions
```
It sounds like they are loaded twice, probably because they appeared twice when nemo iterate XDG_DATA_DIRS. The fastest fix I can think of (and I already confirm it fixes this issue) is to patch nemo and replace all
```c
g_build_filename (data_dirs[i], "nemo", "actions", NULL)
```
with
```c
g_build_filename (NEMO_DATADIR, "actions", NULL)
```
I am not sure how this will impact users if they wish to add their own nemo actions, but I will probably go ahead and commit this when I revisit this issue some day and find nobody actually cares about that. I definitely appreciated a better fix.

### Notify maintainers

@mkg20001 (and me!)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.5, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(bobby285271): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190781
