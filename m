From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.data-accessor-template
Date: Wed, 03 May 2023 20:04:37 +0000
Message-ID: <229736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229736
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```sh
$ nix-build --no-out-link -A haskellPackages.data-accessor-template --arg config '{ allowBroken = true; }'
# ...
Setup: Encountered missing or private dependencies:
template-haskell >=2.11 && <2.17

error: builder for '/nix/store/7vxf46mfr2nzpma8qx2nc6fsan0hkcs9-data-accessor-template-0.2.1.16.drv' failed with exit code 1;
```
(This is my first time working with Haskell packaging, apologies if I'm missing the obvious.)

`doJailbreak` fails with a changed definition of [`TyVarBndr`](https://hackage.haskell.org/package/th-abstraction-0.4.3.0/docs/Language-Haskell-TH-Datatype-TyVarBndr.html).

Pinning a valid `template-haskell` version in `configuration/-hackage2nix/main.yaml`,
```nix
- template-haskell == 2.16.0.0
```
This older version of `template-haskell` then fails,
```sh
$ nix-build --no-out-link -A haskellPackages.template-haskell_2_16_0_0
# ...
Configuring template-haskell-2.16.0.0...

Setup: Encountered missing or private dependencies:
base >=4.11 && <4.15, ghc-boot-th ==8.10.1

error: builder for '/nix/store/w59v3z85k7v7prg1nzva3lnshvnfc28l-template-haskell-2.16.0.0.drv' failed with exit code 1;
```
Again the naïve `doJailbreak` fails on a changed definition in `base`,
```sh
$ nix-build --no-out-link -A haskellPackages.template-haskell_2_16_0_0
# ...
[3 of 9] Compiling Language.Haskell.TH.Syntax ( Language/Haskell/TH/Syntax.hs, dist/build/Language/Haskell/TH/Syntax.o, dist/build/Language/Haskell/TH/Syntax.dyn_o )

Language/Haskell/TH/Syntax.hs:704:24: error:
    Not in scope: data constructor ‘LiftedRep’
    Perhaps you meant variable ‘trLiftedRep’ (imported from Data.Data)
    |
704 |   default lift :: (r ~ 'LiftedRep) => t -> Q Exp
    |                        ^^^^^^^^^^
error: builder for '/nix/store/9mqq4kb3sarssyrv4gaz32hvckbv3ail-template-haskell-2.16.0.0.drv' failed with exit code 1;
```
### Idea for solution

At this point the transitive inclusion in of older dependencies seems non-ideal. [template-haskell-compat](https://hackage.haskell.org/package/template-haskell-compat-v0208) seems suited to this task of providing shims to the older definitions, but I've never used this package and am unsure about how to add this as a dependency.

### Notify maintainers

@thielema

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.109, NixOS, 22.11 (Raccoon), 22.11.4009.5dab6490fe6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixpkgs-unstable"`
 - channels(jleightcap): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229736
