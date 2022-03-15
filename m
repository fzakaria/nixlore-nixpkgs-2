From: "d3zd3z" <d3zd3z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet overwrites HOME environment variable
Date: Tue, 15 Mar 2022 17:58:50 +0000
Message-ID: <164295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164295
X-GitHub-Login: d3zd3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A shell with 'dotnet-sdk_6' from unstable results in a shell where `$HOME` is set to a temporary directory, rather than the user's actual home directory. This makes numerous things fail to work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -I nixpkgs=<path-to-unstable> -p dotnet-sdk_6`
2. `echo $HOME`

### Expected behavior
The value of `$HOME` should not change when bringing in a given package.

### Additional context
This appears to be caused by
```
commit 8ef298b84f6c2426b62987f0eb31d5b754c990f3
Author: Ivar Scholten <ivar.scholten@protonmail.com>
Date:   Fri Mar 4 14:08:44 2022 +0100

    dotnet: add setup hook to set required env vars
```
### Notify maintainers
- @kuznero

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.105, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(davidb): `"unstable-22.05pre360355.b0e141e3fe1"`
 - channels(root): `"nixos-21.11.336515.0f85665118d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164295
