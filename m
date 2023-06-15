From: "matleborgne" <matleborgne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: "coreutils" options not recognized for "du" and "ls" --block-size command
Date: Thu, 15 Jun 2023 20:22:23 +0000
Message-ID: <237975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237975
X-GitHub-Login: matleborgne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The **du** command has unrecognized options, like **--block-size**, but only in NixOS.
Same error for **ls** command, but strangely not for **df** command.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add **coreutils** to environment packages
2. Try for instance `du -h` command => everything ok
3. Try `du -BMB` or `du --block-size=MB` and it does not work
4. The output is "command unrecognized -B"

### Additional context
The command `man du` tells me that `du --block-size` and `du -B` are correct.
I have the same error for `du --version` which is not recognized.

I tried on other distros, no problem
I have a **workaround** for NixOS, which is `nix-shell -p coreutils`, and then `du -BMB` works.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.589.a558f7ac29f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237975
