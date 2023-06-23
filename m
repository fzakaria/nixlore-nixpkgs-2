From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qalculate-qt pulls in a lot of run-time dependencies
Date: Fri, 23 Jun 2023 23:53:00 +0000
Message-ID: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing `qalculate-qt` causes large dependencies such as `clang` and `llvm` to be pulled in at run-time

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `qalculate-qt`
2. run `nix path-info --recursive --closure-size --size --human-readable /nix/store/*qalculate-qt-4.6.1`
3. observe that some of the large dependencies such as `clang` are pulled in.

### Expected behavior
I'd expect `clang` and `llvm` to be build-time dependencies, and as such shouldn't be needed at run-time

### Additional context
The additional dependencies are being pulled in due to `qtttools`, which itself should be a build dependency. 

FWIW, [Arch package](https://archlinux.org/packages/extra/x86_64/qalculate-qt/) declares `qt6-tools` as a *make* dependency

### Notify maintainers
@alyaeanyx 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.11 (Tapir), 23.11.20230622.e603dc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(xxxxxx): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239487
