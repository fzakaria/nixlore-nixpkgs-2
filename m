From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wiimms-iso-tools can't run some subcommands
Date: Sat, 28 Jan 2023 16:07:29 +0000
Message-ID: <213181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213181
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This tool have too many commands / subcommands to check them all for failures. I ran into one that I had an issue with... `wit extract`. I haven't tried any other commands / subcommands and may not need to.

- `wit help` printed help just fine.
- `wit extract` exited with an error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Obtain a GC/Wii image.
2. Use commands like `wit extract Game.iso Game-Dir`.
3. Get an error instead of Game folder.

### Expected behavior

Run `wit extract` commands to extract GC/Wii images without issues.

### Screenshots

AN output of `wit extract` when I tried to extract literally anything. Nothing worked.
```
❯ wit extract Game.iso Game-Dir
*****  wit: Wiimms ISO Tool v3.02a r0 x86_64 - Dirk Clemens - 2023-01-05  *****
!! wit: ERROR #126 [FATAL ERROR] in wd_read_part() @ src/libwbfs/wiidisc.c#865
!!      ASSERTION FAILED !!!
```
### Additional context

I tried Archlinux next (`v3.05a`). No issue.
I think it is a source code issue with getting this running on Nix and/or NixOS.

### Notify maintainers

@nilp0inter

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 23.05 (Stoat), 23.05pre447289.9b97ad7b433`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(chris): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213181
