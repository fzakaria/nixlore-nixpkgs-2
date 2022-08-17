From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Load user's login shell environment for graphical sessions
Date: Wed, 17 Aug 2022 23:58:17 +0000
Message-ID: <187191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187191
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently the xsession wrapper is [hard-coded to emulate the login shell for sh](https://github.com/NixOS/nixpkgs/blob/3e43b5e4bc1d80da0a39bf0155357d9bd4495cae/nixos/modules/services/x11/display-managers/default.nix#L37-L40).

This should be generalized to load the environment for whatever shell the user configured. Similarly to SDDM's default Xsession wrapper script: https://github.com/sddm/sddm/blob/v0.19.0/data/scripts/Xsession#L8-L51

Decoupling bash-specific sourcing from the xsession wrapper could also make it possible to disable bash again: https://github.com/NixOS/nixpkgs/commit/90dac235bb409e5795aa460b34388c455178035c.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set user's shell to bash `users.users.<name>.shell = bash`
2. Add `~/.bash_profile` file with exports
3. `~/.bash_profile` will be sourced in a tty login shell, but not a graphical session.

### Expected behavior

A graphical session should have the same environment as a tty login for the user's configured shell.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0, NixOS, 22.11 (Raccoon), 22.11.20220813.65c15b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/store/28fq18g5rbzn29di36pcnaz4qpwdf1r3-source`
```
@LoveIsGrief

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187191
