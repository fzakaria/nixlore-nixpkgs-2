From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: command_not_found_handle needs to be rewritten for flakes
Date: Sat, 30 Apr 2022 18:49:22 +0000
Message-ID: <171054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171054
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The function `command_not_found_handle` which is defined in `/etc/bashrc` by default with NixOS, needs to be rewritten for flakes. A pure flake system does not have anything in its channels, meaning that `/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite` doesn't exist, which means that `command_not_found_handle` does not work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Remove any channels on your system, such that `nix-channel --list` returns nothing, both as root and as a user.
2. Ensure `hello` is not available on the `$PATH`
3. Type `hello` into your terminal
4. Notice that the shell does not tell you how to install `hello`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console

user: matthew ~ 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05.20220426.e10da1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(root): `""`
 - channels(matthew): `""`
 - nixpkgs: `/nix/store/yyddvwq452qsvpgb104mllpq0hkkmsqx-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171054
