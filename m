From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cross-compiling knot-resolver fails on LMDB check
Date: Wed, 21 Jun 2023 15:33:12 +0000
Message-ID: <239014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239014
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`flake.nix`:
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  outputs = { nixpkgs, ... }: {
    nixosConfigurations = {
      example = nixpkgs.lib.nixosSystem {
        system = "armv6l-linux";
        modules = [ "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix" ] ++ [({ pkgs, ... }: {
          services.kresd = {
            enable = true;
            package = pkgs.knot-resolver.override {
              extraFeatures = true;
            };
          };
          nixpkgs = {
            # https://github.com/NixOS/nix/issues/3843
            buildPlatform.system = "x86_64-linux";
            hostPlatform.system = "armv6l-linux";
            overlays = [
              # https://github.com/NixOS/nixpkgs/issues/126755
              (final: parent: {
                makeModulesClosure = args: parent.makeModulesClosure (args // { allowMissing = true; });
              })
            ];
          };
        })];
      };
    };
  };
}
```

Then:
```bash
nix build .#nixosConfigurations.example.config.system.build.sdImage
```

In case you need the `flake.lock`: https://gist.github.com/ether42/ae358d321208c9203022dbf819a14113

### Build log

```
nix build .#nixosConfigurations.example.config.system.build.sdImage
error: builder for '/nix/store/674xn3jik7d5nsblha95chxx3rmm5qxf-knot-resolver-armv6l-unknown-linux-gnueabihf-5.6.0.drv' failed with exit code 1;
       last 3 log lines:
       > Checking that 'http' module loads, i.e. lua search paths work:
       > [cache ] LMDB error: Operation not supported
       > [system] error while loading config: ...nown-linux-gnueabihf-5.6.0/lib/knot-resolver/sandbox.lua:464: can't open cache path '.'; working directory '/build'; Operation not supported (workdir '/build')
       For full logs, run 'nix log /nix/store/674xn3jik7d5nsblha95chxx3rmm5qxf-knot-resolver-armv6l-unknown-linux-gnueabihf-5.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/9wvwglb47msphvhwfvdf10ngrsiagwkv-system-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fhfxp53gflinlhrgs010hr4wxwips61m-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jdfmn8pravac4w76ky3958pvf75plr1d-nixos-system-nixos-23.11.20230609.ae766d5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y3ckdd3n0kcp91cs1bpryld08973xmpv-ext4-fs.img.zst-armv6l-unknown-linux-gnueabihf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r1fhsv01dn4fswyhbc07my6gh2f3bvrf-nixos-sd-image-23.11.20230609.ae766d5-armv6l-linux.img-armv6l-unknown-linux-gnueabihf.drv' failed to build

nix log /nix/store/674xn3jik7d5nsblha95chxx3rmm5qxf-knot-resolver-armv6l-unknown-linux-gnueabihf-5.6.0.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/674xn3jik7d5nsblha95chxx3rmm5qxf-knot-resolver-armv6l-unknown-linux-gnueabihf-5.6.0.drv^*'
Checking that 'http' module loads, i.e. lua search paths work:
[cache ] LMDB error: Operation not supported
[system] error while loading config: ...nown-linux-gnueabihf-5.6.0/lib/knot-resolver/sandbox.lua:464: can't open cache path '.'; working directory '/build'; Operation not supported (workdir '/build')
```

### Additional context

This seems to be caused by the [wrapper](https://github.com/NixOS/nixpkgs/blob/04af42f3b31dba0ef742d254456dc4c14eedac86/pkgs/servers/dns/knot-resolver/default.nix#L129-L131), which is enabled with the `extraFeatures`.

`boot.binfmt.emulatedSystems = [ "armv6l-linux" ];` is set so it's probably not just a simple binary incompatibility (I believe it shouldn't be necessary when setting both `buildPlatform.system` and `hostPlatform.system` but it appears the scripts generating the images expect to be run from the target).

### Notify maintainers

@vcunat (thanks!)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.32, NixOS, 23.11 (Tapir), 23.11.20230609.ae766d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""` (flake, see `flake.lock`)
 - nixpkgs: `/etc/nix/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239014
