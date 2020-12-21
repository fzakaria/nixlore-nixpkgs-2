From: "cid-chan" <cid-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/borgbackup: If the activation-script populates $HOME, .config is created with root as owner.
Date: Mon, 21 Dec 2020 16:28:04 +0000
Message-ID: <107330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107330
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`install -o USER -g GROUP -d FILE` recursively creates directories but does not correctly set the permissions of any parent directory created by the command.

Since the activation script is run very early during the boot-process, install creates the directories `$HOME/.config` and `$HOME/.cache` if they didn't exist before but they keep being owned by root.

This might result in `home-manager` unable to create directories if run in a tmpfs on root with tmpfs on home scenario.

**To Reproduce**
Steps to reproduce the behavior:
1. Follow this https://elis.nu/blog/2020/05/nixos-tmpfs-as-root/
2. Also follow this https://elis.nu/blog/2020/06/nixos-tmpfs-as-home/

You will see that `$HOME/.config` is owned by root with a single directory `borg` in there. Only the directory `borg` will have the correct ownership set on it.

**Expected behavior**
3. Use home-manager as nixos-module
`$HOME/.config` and `$HOME/.cache` is owned by the user.

**Additional context**
This only happens if the `$HOME`-directory is populated by the activation-script on boot.

**Notify maintainers**
@dotlambda 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.15, NixOS, 20.09.2331.7d57790bc12 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2331.7d57790bc12"`
 - channels(cid): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nixos/backups/borgbackup
```

**Making a PR was too much red-tape.**
This fixed it for me but finding out everything needed for testing the change and finding out how to run the associated tests for borgbackup was too hard.

https://github.com/cid-chan/nixpkgs/commit/9fb89dfd60df49a9e9277c5e9b0d5be3b773867d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107330
