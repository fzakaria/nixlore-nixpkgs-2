From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncdu: Illegal instruction (core dumped)
Date: Mon, 08 Aug 2022 08:55:18 +0000
Message-ID: <185644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The new version of ncdu crashes at runtime.
However, when run in a nix-shell, the 1.16 version is grabbed so it works:
```console
[gaetan@server:~]$ ncdu --version
ncdu 2.1.2

[gaetan@server:~]$ ncdu
Illegal instruction (core dumped)

[gaetan@server:~]$ nix-shell -p ncdu --command "ncdu --version"
ncdu 1.16

[gaetan@server:~]$ nix-shell -p ncdu --command ncdu       # It works
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `ncdu` to the system packages
2. run ncdu

### Expected behavior
The program works as expected.

### Additional context
I am using the `nixos-unstable` channel.
Bug report on ArchLinux: https://bugs.archlinux.org/task/74046

### Notify maintainers
@pSub @SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[gaetan@server:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11.20220808.0e27b0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185644
