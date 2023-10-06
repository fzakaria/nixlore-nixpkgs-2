From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: retroarchFull (mame core)
Date: Fri, 06 Oct 2023 21:42:39 +0000
Message-ID: <259462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259462
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build retroarchFull

### Build log

```
trying https://github.com/libretro/mame/archive/3d612fb19eb95c0ae322c3cab343857b14a65a9c.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  195M    0  195M    0     0  1430k      0 --:--:--  0:02:20 --:--:-- 1468k
unpacking source archive /tmp/nix-build-source.drv-3/3d612fb19eb95c0ae322c3cab343857b14a65a9c.tar.gz
warning: dumping very large path (> 256 MiB); this may run out of memory
error: hash mismatch in fixed-output derivation '/nix/store/cl8nrv298ilx36icqkk298jmbgydp6x7-source.drv':
         specified: sha256-ibd8HEKQJo7hrhzqYDu6LzMmIFncXCafod9VXBx9OU0=
            got:    sha256-aXQJ789ujl9Ly17UNcwX6E2J46s6lZ+ZRlnweHMkVIA=
note: keeping build directory '/tmp/nix-build-source.drv-3'
error: 1 dependencies of derivation '/nix/store/jl34jlbbbzpaxypl8v7dw7klwzhaaq18-libretro-mame-unstable-2023-09-24.drv' failed to build
```

### Additional context

The hash at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/emulators/retroarch/hashes.json#L248 does not match what is downloaded. Does anyone have the previous download of  https://github.com/libretro/mame/ rev 3d612fb19eb95c0ae322c3cab343857b14a65a9c available, so we can see what was changed?

### Notify maintainers

@matthewbauer @aanderse @edwtjo @MP2E @thiagokokada @kolbycrouch

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-84-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259462
