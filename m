From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add metaprogram to fzf
Date: Thu, 05 Oct 2023 02:30:09 +0000
Message-ID: <259105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259105
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fzf does not have meta.metaProgram. Can anyone add it?

### Steps To Reproduce
Steps to reproduce the behavior:
1. use lib.getExe fzf in bash.nix

### Expected behavior
This is a very small bug, that throws this warning due to fzf not having a metaprogram.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/92603465/e1ee055d-5ec3-4a16-9b80-a6a985eeddfa)

### Additional context
![image](https://github.com/NixOS/nixpkgs/assets/92603465/f09f67be-cef8-427d-b960-6a35ee6f839a)
This is my shellAliases in bash.nix. I use home manager and flake. Using lib.getExe shows this warning, if I don't use lib.getExe then it doesn't. Also this is just a warning and not an error. Nix then assumes the metaprogram itself and the alias works just fine.
Also this happens only the first time, as the nixos then assumes the package name to be the metaprogram, but for anyone newly installing and seeing these red warning lines can be scary.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230925.6500b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230925.6500b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259105
