From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bashInteractive evaluates to multiple store paths
Date: Fri, 06 May 2022 17:44:56 +0000
Message-ID: <171840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171840
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In trying to `nix develop` a flake I am seeing the following:
```console
error (ignored): error: argument 'github:NixOS/nixpkgs/c464dc811babfe316ed4ab7bbc12351122e69dd7#bashInteractive' should evaluate to one store path
```
This flake uses the above nixpkgs however I can reproduce this on the nixpkgs from my system too:
```console
[jkolb@nixos:~/nixpkgs]$ nix why-depends nixpkgs#bashInteractive nixpkgs#bashInteractive
error: argument 'flake:nixpkgs#bashInteractive' should evaluate to one store path
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix why-depends nixpkgs#bashInteractive nixpkgs#bashInteractive`

### Expected behavior
nixpkgs#bashInteractive should evaluate to one store path.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@dtzWill

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.36, NixOS, 22.05 (Quokka), 22.05.20220505.c777cdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220503_9489b4b`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171840
