From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: environment variable GUILE_LOAD_PATH is not set in guile_3_0
Date: Wed, 08 Jun 2022 15:36:03 +0000
Message-ID: <176918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176918
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
simply install guile_3_0 then echo $GUILE_LOAD_PATH

### Expected behavior
`GUILE_LOAD_PATH` should be set

### Additional context
https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/development/interpreters/guile/setup-hook-3.0.sh#L1-L8
Actually the path is now /nix/store/...-guile-3.0.8/share/guile/3.0 instead of either of the path shown above
```console
[nix-shell:/nix/store/anziysfkarp320fcfcg30nv0iq7ybgb7-guile-3.0.8]$ tree -L 3
.
├── bin
│   ├── guild
│   ├── guile
│   ├── guile-config
│   ├── guile-snarf
│   └── guile-tools -> guild
├── lib
│   ├── guile
│   │   └── 3.0
│   ├── libguile-3.0.la
│   ├── libguile-3.0.so -> libguile-3.0.so.1.5.0
│   ├── libguile-3.0.so.1 -> libguile-3.0.so.1.5.0
│   ├── libguile-3.0.so.1.5.0
│   └── libguile-3.0.so.1.5.0-gdb.scm
└── share
    ├── guile
    │   └── 3.0
    └── man
        └── man1

9 directories, 10 files

```

### Notify maintainers
@AndersonTorres @lovek323 @vrthra 


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.583.ca2629644d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(user): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176918
