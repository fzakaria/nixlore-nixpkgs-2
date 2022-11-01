From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: git-promp.sh is not sourced
Date: Tue, 01 Nov 2022 21:15:19 +0000
Message-ID: <199046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199046
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
git package includes `git-prompt.sh` which defines functions for shell prompt customization like `__git_ps1`. Even though the file is included it's not sourced by default and doesn't make the functions available.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Install `git` package system-wide.
2. Call one of the functions provided:

```console
$ __git_ps1
__git_ps1: command not found
```

3. Source the file manually:

```console
$ source /run/current-system/sw/share/bash-completion/completions/git-prompt.sh
```

4. The function becomes available:

```console
$ __git_ps1
(main *=)
```

### Expected behavior
`__git_ps1` shell function being available out of the box when `git` package installed.

### Additional context

Making the prompt functions available when bash completions are enabled seem to have been the original intention of #3678. However one might also argue that the functions should not be sourced by default if someone doesn't use git prompt customisations provided. It could be placed behind an option but I'm not sure it's worth the hassle.

### Notify maintainers

cc @primeos @wmertens @globin

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.11 (Raccoon), 22.11pre422531.d40fea9aeb8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199046
