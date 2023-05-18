From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upterm bin not found
Date: Thu, 18 May 2023 10:27:16 +0000
Message-ID: <232588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232588
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

somehow upterm not found.

```
➜  ~ ls -lha /nix/store/ | grep dr- | grep upterm
dr-xr-xr-x    4 root root    4,0K Jan  1 1970 238xps8q5caipvzh93fb6y9lgyw8gcaz-upterm-0.9.0
dr-xr-xr-x    2 root root    4,0K Jan  1 1970 g7yrb4rhcwr0vrc16c6xm5j7vvj9phkd-unit-uptermd.service
dr-xr-xr-x    3 root root    4,0K Jan  1 1970 pa8k4fbfngvn1jifvvgk6wns9ijnhshv-unit-script-uptermd-pre-start
➜  ~ ls -lha /var/run/current-system/sw/bin/ | grep upterm
➜  ~ ls -lha /nix/store/238xps8q5caipvzh93fb6y9lgyw8gcaz-upterm-0.9.0/bin/
total 28M
dr-xr-xr-x 2 root root 4,0K Jan  1 1970 .
dr-xr-xr-x 4 root root 4,0K Jan  1 1970 ..
-r-xr-xr-x 2 root root  15M Jan  1 1970 upterm
-r-xr-xr-x 2 root root  14M Jan  1 1970 uptermd
➜  ~ upterm
fish: Unknown command: upterm
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable uptermd services
```
  services = {
    uptermd = {
      enable = true;
    };
  };

```
2. rebuild system and run upterm
```
➜  ~ upterm
fish: Unknown command: upterm
```

### Expected behavior

upterm can work properly.

### Screenshots

![Screenshot_20230518_172243](https://github.com/NixOS/nixpkgs/assets/45872139/f363a32a-76ea-4ed9-8bd5-6f44a7bb0c27)

### Additional context
none.

### Notify maintainers

@hax404

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
➜  ~ nix-shell -p nix-info --run 'nix-info -m'
this path will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/0jmdsgfnd6aakxdr0sl5l7zzfs59hdrw-stdenv-linux
copying path '/nix/store/0jmdsgfnd6aakxdr0sl5l7zzfs59hdrw-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1, NixOS, 22.11 (Raccoon), 22.11.4147.9656e85a15a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232588
