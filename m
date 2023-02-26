From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hugin crashes
Date: Sun, 26 Feb 2023 14:52:58 +0000
Message-ID: <218452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218452
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At first, it was crashing because addr2line was not found, which I fixed by installing binutils. Should it be a dependency?
Now it is crashing giving `IOT instruction (core dumped)  hugin` when running from zsh and `line 3: 566139 Aborted                 (core dumped) hugin` when running in nix-shell.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p hugin --run hugin`

### Expected behavior
Hugin works

### Notify maintainers

@hrdinka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 22.11 (Raccoon), 22.11.2720.50c23cd4ff6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218452
