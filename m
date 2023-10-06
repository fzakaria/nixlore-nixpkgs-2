From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: retroarchFull
Date: Fri, 06 Oct 2023 07:03:58 +0000
Message-ID: <259339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259339
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build retroarchFull

### Build log

```
building '/nix/store/ar1wjy3y3436zd55mcq2n7vk42j17pfs-source.drv'...

trying https://github.com/libretro/RetroArch/archive/v1.15.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 46.9M    0 46.9M    0     0   849k      0 --:--:--  0:00:56 --:--:-- 1434k
unpacking source archive /tmp/nix-build-source.drv-0/v1.15.0.tar.gz
hash mismatch in fixed-output derivation '/nix/store/hjg6fnsy6ai9gba3ibl8c5m54fl41gbm-source':
  wanted: sha256:1dsrc39dxsvvargjxda0zswyx3fgwhrq0sxfy66a2anzkpg934wh
  got:    sha256:1ii31mc7wfd386rzyxqk8nmx5a13f9iqz47991z4zx0d8gqcchzg
cannot build derivation '/nix/store/6787g6bggy6hjr97zhkaj0a4d6v1hf92-retroarch-bare-1.15.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k592lwk13r4m6c3k2d4l2b967bk3im7s-retroarch-bare-1.15.0.drv': 1 dependencies couldn't be built
building '/nix/store/arbhcmkx3jw8ar0xvw74p1zc1w748mrs-source.drv'...
cannot build derivation '/nix/store/7kcvg8ipnn98brm60pyypbhh1dhsrm7c-retroarch-with-cores-1.15.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7kcvg8ipnn98brm60pyypbhh1dhsrm7c-retroarch-with-cores-1.15.0.drv' failed
```

### Additional context

The hash at https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/emulators/retroarch/default.nix#L60 does not match what is downloaded. Does anyone have the previous download of `v1.15.0` available, so we can see what was changed?

### Notify maintainers

@matthewbauer @aanderse @edwtjo @MP2E @thiagokokada @kolbycrouch

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/jlx0nh7j7lfsi1sfjlvsp7f0bfjgnnaf-nix-info
copying path '/nix/store/jlx0nh7j7lfsi1sfjlvsp7f0bfjgnnaf-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-23-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixpkgs-23.05.4065.3b79cc4bcd9c, nixos-23.05-23.05.4065.3b79cc4bcd9c"`
 - nixpkgs: `/nix/store/7nxyk1qxrsgc84pqxyb6xmlrillay4nh-nixpkgs-23.05.4065.3b79cc4bcd9c/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259339
