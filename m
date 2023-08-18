From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken Haskell package `arion-compose` on `haskell-updates` branch
Date: Fri, 18 Aug 2023 02:21:10 +0000
Message-ID: <249868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249868
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On the `haskell-updates` branch:
```
$ nix build .#haskellPackages.arion-compose
error:
       … in the left operand of the update (//) operator

         at /nix/store/yziw8dhvlc0x9bscqiap5ghi871s9vvy-source/pkgs/development/haskell-modules/lib/compose.nix:40:7:

           39|     mkDerivation = drv: (args.mkDerivation drv).override f;
           40|   })) // {
             |       ^
           41|     overrideScope = scope: overrideCabal f (drv.overrideScope scope);

       error: assertion '((super).arion-compose.version == "0.2.0.0")' failed

       at /nix/store/yziw8dhvlc0x9bscqiap5ghi871s9vvy-source/pkgs/development/haskell-modules/configuration-common.nix:241:30:

          240|   # 2023-07-27: Allow base-4.17
          241|   arion-compose = dontCheck (assert super.arion-compose.version == "0.2.0.0"; doJailbreak super.arion-compose);
             |                              ^
          242|
```
On `nixpkgs-unstable` and `master` it is fine

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix build github:nixos/nixpkgs/haskell-updates#haskellPackages.arion-compose
```
### Expected behavior

Command should succeed like
```
$ nix build .#haskellPackages.text_2_0_2   
```
### Screenshots

### Additional context

https://hackage.haskell.org/package/arion-compose

https://search.nixos.org/packages?channel=unstable&show=haskellPackages.arion-compose&from=0&size=50&sort=relevance&type=packages&query=arion-compose

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-11-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(peterbecich): `"nixos, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/peterbecich/.nix-defexpr/channels/nixpkgs`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249868
