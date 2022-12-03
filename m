From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: miniupnpc: missing binary
Date: Sat, 03 Dec 2022 13:58:20 +0000
Message-ID: <204291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204291
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`miniupnpc` package used to provide the `upnpc` binary. Now it only contains library files.

### Steps To Reproduce
```console
$ nix build nixpkgs#miniupnpc
$ ./result/bin/upnpc
result/bin/upnpc: command not found

$ tree result
result
├── include
│   └── miniupnpc
│       ├── igd_desc_parse.h
│       ├── miniupnpc_declspec.h
│       ├── miniupnpc.h
│       ├── miniupnpctypes.h
│       ├── miniwget.h
│       ├── portlistingparse.h
│       ├── upnpcommands.h
│       ├── upnpdev.h
│       ├── upnperrors.h
│       └── upnpreplyparse.h
└── lib
    ├── cmake
    │   └── miniupnpc
    │       ├── libminiupnpc-shared.cmake
    │       ├── libminiupnpc-shared-release.cmake
    │       ├── libminiupnpc-static.cmake
    │       ├── libminiupnpc-static-release.cmake
    │       ├── miniupnpc-config.cmake
    │       └── miniupnpc-private.cmake
    ├── libminiupnpc.a
    ├── libminiupnpc.so -> libminiupnpc.so.17
    ├── libminiupnpc.so.17 -> libminiupnpc.so.2.2.3
    ├── libminiupnpc.so.2.2.3
    └── pkgconfig
        └── miniupnpc.pc

6 directories, 21 files
```
### Expected behavior

`bin/upnpc` is available.

Previous working build (before #202815):
```console
$ nix build nixpkgs/7cce48d5970c234072b2d35113ce3368625fd64e#miniupnpc
$ tree result
result
├── bin
│   ├── external-ip
│   └── upnpc
├── include
│   └── miniupnpc
│       ├── igd_desc_parse.h
│       ├── miniupnpc_declspec.h
│       ├── miniupnpc.h
│       ├── miniupnpctypes.h
│       ├── miniwget.h
│       ├── portlistingparse.h
│       ├── upnpcommands.h
│       ├── upnpdev.h
│       ├── upnperrors.h
│       └── upnpreplyparse.h
├── lib
│   ├── libminiupnpc.a
│   ├── libminiupnpc.so -> libminiupnpc.so.16
│   └── libminiupnpc.so.16
└── share
    └── man
        └── man3
            └── miniupnpc.3.gz

7 directories, 16 files
```
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Seems that this was introduced by #202815

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20221130.e76c78d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/store/8c75f43ms4brvphrgdy1a8vy5dy1j0si-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204291
