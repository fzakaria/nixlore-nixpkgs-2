From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antlr-runtime-cpp build issue affecting nixos rebuild
Date: Wed, 26 Oct 2022 22:41:09 +0000
Message-ID: <197985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197985
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

1. build *antlr-runtime-cpp-4.9.3*

which is part of the following dependency tree:

```
error: 1 dependencies of derivation '/nix/store/mfnq7cznmx3fvm80kgp7w8xdh88sf2yw-python3.10-afdko-3.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6l5gap4df3q3j28xbbf4by6vm958c7qg-python3.10-nototools-0.2.17.drv' failed to build
error: 2 dependencies of derivation '/nix/store/cd42pjz1vhviwr35n72h1v8rhsb96yns-python3-3.10.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pqn7g4509lk83rq0506n817r9ml5djgh-noto-fonts-emoji-2.038.drv' failed to build
error: 1 dependencies of derivation '/nix/store/97pf9f4zjxa46qaazvsd8fwdip4y32ip-fc-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gdwfanr8gcqijkya8ix9xfdhzfhlhswg-xserver.conf.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2kjldlxvxq1lba3y1s1jz5hrcsvsvglh-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lhzjj5s6cwalrlwxscyqp9mb9bxgwj5k-unit-display-manager.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1mg8jnri4ad67q18c2qrxg3pgbpz6w0d-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y6q37nlpnybm84ck2b642j8a41jlgjwv-fontconfig-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/3y0kc6wqgcddfcxv4yfkn56fad71bbsl-abstractions-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d0afah2klcgfxxfc1m81bzi9j8k8dpda-apparmor.d.drv' failed to build
```
 

### Build log

```
building '/nix/store/rkzbl90775l062v6bhn9va8b3siwqdkv-antlr-runtime-cpp-4.9.3.drv'...
unpacking sources
unpacking source archive /nix/store/mkmp5f1hh81m4gpfi3gw6sjjk204yqlw-source
source root is runtime/Cpp
chmod: cannot access 'runtime/Cpp': No such file or directory
error: builder for '/nix/store/rkzbl90775l062v6bhn9va8b3siwqdkv-antlr-runtime-cpp-4.9.3.drv' failed with exit code 1

```

### Additional context

Reverting 83b0d09f1c0988883af87a3e469c51d1a6c12444 fixes the build issue

### Notify maintainers

@workflow / @Technius 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.5, NixOS, 22.11 (Raccoon), 22.11.git.9fcfa4400aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixos-small"`
 - channels(fabian): `"home-manager, nixos-19.03-19.03, nixos-19.09-19.09, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.05-21.05, nixos-21.11-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197985
