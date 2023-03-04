From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openjdk (staging-next, aarch64-linux)
Date: Sat, 04 Mar 2023 15:37:34 +0000
Message-ID: <219513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219513
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. build *openjdk* (or any version from 11 to 19; 8 is not affected)

### Build log

https://hydra.nixos.org/build/211484263/nixlog/4

### Additional context

The expression
```nix
  buildFlags = [ "images" ];
```
translates to `make SHELL=$SHELL images`, which mysteriously fails; while the expression
```nix
  buildPhase = ''
    runHook preBuild

    make images

    runHook postBuild
  '';
```
works fine.

### Notify maintainers

#219444

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230222.988cc95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219513
