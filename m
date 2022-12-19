From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.scipy can't be build with other blasProvider than openBlas
Date: Mon, 19 Dec 2022 15:35:41 +0000
Message-ID: <206866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206866
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When overriding `blasProvider` in `blas` with basically anything else than OpenBLAS, SciPy fails to build. The reason seems to be commit 44ae9b6090fa093d169d96294498fb2558cf896f where the meson build is introduced. [Meson defaults to OpenBLAS and requires flags to build with generic BLAS and Lapack](https://docs.scipy.org/doc/scipy/dev/contributor/meson_advanced.html#blas-lapack-selection). The current build works by accident, as SciPy uses the `blasProvider` passthru of NumPy instead of the generic BLAS wrapper or `blas` (without `.blasProvider`) in Nixpkgs, which happens to be OpenBLAS.

### Steps To Reproduce
Steps to reproduce the behavior:
```bash
nix-build -E '
  let blasOvl = final: prev: {
        blas = prev.blas.override { blasProvider = prev.amd-blis; };
        lapack = prev.lapack.override { lapackProvider = prev.amd-libflame; };
      };
      nixpkgs = import ./default.nix {
        overlays = [ blasOvl ];
      };
   in nixpkgs.python3.pkgs.scipy
'
```
### Expected behavior
SciPy should build and work with the wrapper of the generic BLAS interface instead of relying on OpenBLAS.

### Notify maintainers
@FRidh 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.20221207.5528350`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(phillip): `"nixpkgs"`
 - nixpkgs: `/home/phillip/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206866
