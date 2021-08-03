From: "InfinityGhost" <InfinityGhost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell failing to parse nix that nix repl doesn't fail
Date: Tue, 03 Aug 2021 02:50:03 +0000
Message-ID: <132484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132484
X-GitHub-Login: InfinityGhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A nix-shell derivation I use daily broke after a system upgrade. `nix-shell` complains with syntax errors, however when loading it in `nix repl` it has no problems.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download [this file](https://gist.github.com/InfinityGhost/acbcdafb2d1f04cb1f2fd03ee12fda21)
2. Run `nix-shell -p shell.nix` (assuming shell.nix is in $PWD)
3. It complains that line 29 (the `in` statement) is an unexpected token despite `nix repl` having no issue parsing the same file.

### Expected behavior
`nix-shell` derivation should work as intended and the environment should be created.

### Screenshots
![image](https://user-images.githubusercontent.com/39218853/127949349-8a4d84f2-a316-4f38-89c5-ea5a38ca731c.png)

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.132, NixOS, 21.11pre302615.967d40bec14 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre304626.8ecc61c91a5"`
 - channels(infinity): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132484
