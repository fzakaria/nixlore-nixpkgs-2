From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jl: build failure due to ghc 9
Date: Mon, 11 Apr 2022 09:52:30 +0000
Message-ID: <168256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168256
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
builder for '/nix/store/rhspfhlw8414pfy394l77v9mp7fyqahv-jl-0.0.5.drv' failed with exit code 1;
last 10 log lines:
>    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> [7 of 9] Compiling JL.Inferer       ( src/JL/Inferer.hs, dist/build/JL/Inferer.o, dist/build/JL/Inferer.dyn_o )
>
> src/JL/Inferer.hs:12:1: warning: [-Wunused-imports]
>     The import of ‘Control.Monad.Writer’ is redundant
>       except perhaps to import instances from ‘Control.Monad.Writer’
>     To import instances alone, use: import Control.Monad.Writer()
>    |
> 12 | import           Control.Monad.Writer
>    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
For full logs, run 'nix log /nix/store/rhspfhlw8414pfy394l77v9mp7fyqahv-jl-0.0.5.drv'.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `pkgs.jl`

### Notify maintainers
@fgaz 
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220403.bc4b9ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - channels(root): `"nixos, nixpkgs"`
 - channels(anselmschueler): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168256
