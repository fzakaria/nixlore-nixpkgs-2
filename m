From: "spacebanana420" <spacebanana420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opencolorio-2.2.0.drv, prevents blender-3.5.1.drv and system-path.drv from building
Date: Sun, 02 Jul 2023 15:00:51 +0000
Message-ID: <241125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241125
X-GitHub-Login: spacebanana420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Change branch to nixos-unstable
2. Add to your configuration.nix ```environment.systemPackages = with pkgs; [blender]```
3. Update with `sudo nixos-rebuild switch --upgrade`

### Build log
[**Full log here**](https://gist.github.com/spacebanana420/f7cb4f002be2abe747b93e304fc30e92)
```console
error: builder for '/nix/store/kk0vyrxba9ijf7gl6jiy67ckdpc90r0z-opencolorio-2.2.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ylg6cfg3s85wkipf6v9qnvjvn7f3if0k-blender-3.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/931ax5x0d41xhrw5kgzvivjv1n19x9fv-system-path.drv' failed to build
building '/nix/store/a5rwmsfv8y0pvq84d0hqzl28fs49n8rd-unit-nix-daemon.service.drv'...
building '/nix/store/3rg3cdv41npwik7sxi9q9qq7ynzwfzkv-unit-nix-optimise.service.drv'...
building '/nix/store/xgk3k2msw2igzmx0ly0szziliyqykybg-unit-nix-optimise.timer.drv'...
building '/nix/store/yzxblpvyizr6nyci5vyh5rra70kj4wsz-unit-pipewire.service-disabled.drv'...
building '/nix/store/57s2927128nh4bj5iiv8mclsifkb28gy-unit-pipewire.socket-disabled.drv'...
building '/nix/store/526h7v9cn446xf53z7pscy7y2359saai-unit-script-nix-gc-start.drv'...
building '/nix/store/754x0yfghqw288mmr97m6djak4p5cvf6-unit-systemd-udevd.service.drv'...
building '/nix/store/ly5hhn2mb93jvlfx79x3b9mf4qi5h2jd-unit-wireplumber.service-disabled.drv'...
error: 1 dependencies of derivation '/nix/store/0rbhvciky3bk7lfvaw8qkjv7yrnnfnqm-nixos-system-CirnOS-23.11pre500267.645ff62e09d.drv' failed to build
```

### Notify maintainers

@cillianderoiste 
@veprbl
@rastertail 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.9, NixOS, 23.11 (Tapir), 23.11pre498616.6b3d1b1cf13`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(space): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241125
