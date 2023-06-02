From: "simonacca" <simonacca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: icesl
Date: Fri, 02 Jun 2023 20:25:54 +0000
Message-ID: <235647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235647
X-GitHub-Login: simonacca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. install `icesl`

### Build log
```
$ nix-shell -p icesl
these 2 derivations will be built:
  /nix/store/i65jb9lza4px5dqv3aay0lcw23463idx-source.drv
  /nix/store/hnqzkmjzayv9mfk1v82l6xbxssgddwaa-iceSL-2.4.1.drv
these 25 paths will be fetched (41.96 MiB download, 187.55 MiB unpacked):
  /nix/store/3dkj1nlx633g2hahbgwg001fcz4xhzx9-hook
[...]
  /nix/store/ym9dbwrcsqdb4h7mwfc2vfhqr2vbzmpy-openssl-3.0.8-bin
copying path '/nix/store/3dkj1nlx633g2hahbgwg001fcz4xhzx9-hook' from 'https://cache.nixos.org'...
[...]
copying path '/nix/store/glmhsgf3kk9ljayayzmjiixbas7sb1g6-curl-7.86.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/i65jb9lza4px5dqv3aay0lcw23463idx-source.drv'...

trying https://icesl.loria.fr/assets/other/download.php?build=2.4.1&os=amd64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 10.8M  100 10.8M    0     0  2280k      0  0:00:04  0:00:04 --:--:-- 2860k
unpacking source archive /build/download.zip
error: hash mismatch in fixed-output derivation '/nix/store/i65jb9lza4px5dqv3aay0lcw23463idx-source.drv':
         specified: sha256-lOgFJVmcFLxlz6onomRJehPz8QluSVZcpExqCieeNmc=
            got:    sha256-gnRxQi6I4kcT6gMsapjN3dYlL9FcpCGonOLgWz+nJHQ=
error: 1 dependencies of derivation '/nix/store/hnqzkmjzayv9mfk1v82l6xbxssgddwaa-iceSL-2.4.1.drv' failed to build
zsh: exit 1
```
### Notify maintainers

@mgttlinger

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.2, NixOS, 22.11 (Raccoon), 22.11.20230518.628d4bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(simon): `""`
 - channels(root): `"nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235647
