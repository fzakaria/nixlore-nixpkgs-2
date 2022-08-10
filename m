From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pre-commit: PATH prepending shadows "system" hook binaries
Date: Wed, 10 Aug 2022 11:35:16 +0000
Message-ID: <185892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185892
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The pre-commit binary wrapper prepends directories to PATH before calling the hidden python .pre-commit-wrapped wrapper. pre-commit allows to run arbitrary system commands, these PATH manipulations intefere with that: https://pre-commit.com/#system

I believe it's an instance of this more general issue: https://github.com/NixOS/nixpkgs/issues/24128

### Steps To Reproduce

A made a small repository which reproduces the issue: https://github.com/iwanb/pre-commit-nix-bug

With pre-commit installed (`nix-shell -p pre-commit`), `./test.sh` calling `pre-commit` fails because it uses `python` from the nix store, while `./test-unwrapped.sh` works because it uses `python` from `bin/python` as expected.

### Expected behavior
No directories are prepended to PATH (and ideally not appended either) and the "system" hook behaves like executing commands in the calling terminal.

Maybe it's just a matter of disabling the wrapper, but I'm bit lost as to how this wrapping works.

### Notify maintainers

@borisbabic
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon), 22.11.20220730.7b9be38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185892
