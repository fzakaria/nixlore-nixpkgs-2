From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-enter --help needs elevated privileges
Date: Thu, 01 Sep 2022 08:08:52 +0000
Message-ID: <189230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189230
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos-enter` does not show a `--help` output gracefully and instead crashes, when run without elevated privileges.

### Steps To Reproduce
Steps to reproduce the behavior:
Run `nixos-enter --help`
```
❯ nixos-enter --help
Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())` in NixOS's wrapper.c failed.
/run/current-system/sw/bin/nixos-enter: line 16:     2 Aborted                 (core dumped) mount --make-rprivate /
```
### Expected behavior
A clear and concise description of what you expected to happen.

`nixos-enter --help`
Should not require elevated privileges to run.

I couldn't find a maintainers attribute, so I will @ some people that committed to the shell script recently.
@lopsided98
@Enzime
@l0b0
@Artturin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-21.11pre304626.8ecc61c91a5, home-manager, home-manager-09-20.09, stable-21.03pre265961.891f607d530, unstable-21.03pre265961.891f607d530"`
 - channels(user): `"home-manager-20.03.tar.gz, nixos-20.09, nixos-20.09-20.09, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189230
