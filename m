From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Set up XDG Base Directory environment variables
Date: Mon, 03 Apr 2023 20:03:51 +0000
Message-ID: <224525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224525
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

[XDG Base Directories](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html) are environment variables that allow to organize the location of configuration, data, etc. in the home directory.
Even with the default values, they make the user's `$HOME` much cleaner: for example, Git by default stores its configuration in `~/.gitconfig`, but with `XDG_CONFIG_HOME` set then it will be stored in `XDG_CONFIG_HOME/git/config`.

The problem is: in NixOS, how does one set up these environment variables declaratively?

A solution could be Home Manager, which has the option [`programs.xdg.enable`](https://github.com/nix-community/home-manager/blob/master/modules/misc/xdg.nix#blob-path) (which needs to be combined with `programs.<shell>.enable` in order to work). However, using Home Manager for such a simple thing is a bit overkill.

Another solution, according to the [Arch Wiki](https://wiki.archlinux.org/title/Environment_variables#Using_pam_env), would appear to be:
```nix
environment.sessionVariables = {
  XDG_CACHE_HOME  = "@{HOME}/.cache";
  XDG_CONFIG_HOME = "@{HOME}/.config";
  XDG_DATA_HOME   = "@{HOME}/.local/share";
  XDG_STATE_HOME  = "@{HOME}/.local/state";
}
```
However, `environment.sessionVariables` doesn't support `@{HOME}`. You could use `\${HOME}` instead, however it may not be initialized when pam_env sets up these environment variables. It happens for example when logging in via TTY to a Fish shell.

Basically, every way I found to set up these variables has a flaw.

## Proposal

Maybe creating some NixOS options specifically for setting up the XDG Base Directories?

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224525
