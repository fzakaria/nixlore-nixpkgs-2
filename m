From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openmoji-{color,black}
Date: Thu, 02 Mar 2023 16:54:00 +0000
Message-ID: <219202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219202
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. build `openmoji-color` or `openmoji-black` on master f8bbedf (or [soon](https://nixpk.gs/pr-tracker.html?pr=218736) unstable channel)

### Build log

https://hydra.nixos.org/log/1l269ga3cygxfpyfff4ff3zyqpk4fw2l-openmoji-14.0.0.drv
```
unpacking sources
unpacking source archive /nix/store/bqm11bwabzwjljd7q16fml2lgkn149f5-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
/build/source/helpers/generate-font-glyphs.js:13
const svgFiles = glob('./color/svg/*.svg');
                 ^

TypeError: glob is not a function
    at Object.<anonymous> (/build/source/helpers/generate-font-glyphs.js:13:18)
    at Module._compile (node:internal/modules/cjs/loader:1254:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1308:10)
    at Module.load (node:internal/modules/cjs/loader:1117:32)
    at Module._load (node:internal/modules/cjs/loader:958:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:81:12)
    at node:internal/main/run_main_module:23:47

Node.js v18.14.2
```
### Additional context
Likely candidate for breakage is the `nodePackages.glob: 8.0.1 -> 9.0.1` bump in https://github.com/NixOS/nixpkgs/pull/218736

> 9.0
>
> This is a full rewrite, with significant API and algorithm changes.

`helpers/generate-font-glyphs.js` & the problematic `scfbuild` usage have recently been dropped by upstream in favour of [googlefonts/nanoemoji](https://github.com/googlefonts/nanoemoji) (https://github.com/hfg-gmuend/openmoji/pull/422), might make sense to avoid messing with this and just bump the package to the latest commit?

### Notify maintainers

@fgaz

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89-xanmod1, NixOS, 22.11 (Raccoon), 22.11.2523.1b82144edfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219202
