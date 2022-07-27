From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: If `environment.sessionVariables`'s string has multiple lines, and Fish is the default shell, only the first line is set
Date: Wed, 27 Jul 2022 22:20:52 +0000
Message-ID: <183162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183162
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If `environment.sessionVariables` has a value whose string spans multiple lines (whether it's achieved with `''` or `\n`), and Fish is set as the default shell for the user, the string won't be parsed correctly on login: only the first line will be set.
For some reason, booting a X11 session (tested on Plasma) "fixes" the problem (until the session ends). Wayland and pure TTY sessions are the ones affected by the bug.
Didn't test ZSH.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open `configuration.nix`
2. `environment.sessionVariables.VAR = "foo\nbar";`
3. `programs.fish.enable = true;`
4. `users.users.name.shell = pkgs.fish;`
5. `sudo nixos-rebuild boot`
6. Reboot and login via TTY;
7. `echo $VAR`
8. Only `foo` will be printed.

### Expected behavior
Both `foo` and `bar` should be printed.

### Logs
Interestingly, if newlines are made within a `''` string, an error can be seen after logging in. This doesn't happen if newlines are made with `\n` in a `"` string.
With:
```nix
environment.sessionVariables.VAR = ''
  foo
  bar
'';
```
the error at login is this: [env-error.txt](https://github.com/NixOS/nixpkgs/files/9281442/env-error.txt)

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.14-zen1, NixOS, 22.11 (Raccoon), 22.11.git.ce49cb7792aM`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183162
