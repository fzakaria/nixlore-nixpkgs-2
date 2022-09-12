From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fluxus: version `GLIBCXX_3.4.29' not found at runtime
Date: Mon, 12 Sep 2022 21:36:44 +0000
Message-ID: <190984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190984
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The package `fluxus` is called with `{ stdenv = gcc10StdenvCompat; }`.
It does not build with the default `stdenv`.
The program crashes at runtime, trying to load mesa libraries that are built with the default `stdenv`
This is seemingly because of a `libstdc++.so` version mismatch: https://gist.github.com/SomeoneSerge/91de146844ea4cb3ae5ae61c3d57cc35

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#fluxus`

### Expected behaviour
The gui works out-of-the box, assuming NixOS with `hardware.opengl.enable` and matching revisions of `nixpkgs` used in the system and for the `fluxus` binary

### Notify maintainers

@brainrape (@brainrake? search.nixos.org shows the former handle)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/51zlypw5hnf1b9lg56vlgfwla5zq1s9w-bash-interactive-5.1-p16-dev
copying path '/nix/store/51zlypw5hnf1b9lg56vlgfwla5zq1s9w-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.20220815.7bd2337`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190984
