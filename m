From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-sdk_6 has files at the root of its $out directory
Date: Fri, 30 Sep 2022 07:58:23 +0000
Message-ID: <193656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193656
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The package `dotnet-sdk_6` includes files at the root of its `$out` directory, increasing the chances for conflicts. (related [discourse discussion](https://discourse.nixos.org/t/collision-between-2-license-txt-from-2-different-packages/22071)).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build github:NixOS/nixpkgs#dotnet-sdk_6`
2. ls -l ./result

You will see a `LICENSE.txt`, a `dotnet` and other files in there.

### Expected behavior

There should only be folders in `./result/`.

### Notify maintainers

@kuznero @mdarocha 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.9-200.fc36.x86_64, Fedora Linux, 36 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - nixpkgs: `/home/cassou/Documents/projects/nix-system/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193656
