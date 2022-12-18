From: "axeltlarsson" <axeltlarsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build with parcel - /dev/tty device not configured, failed to resolve src/index.html
Date: Sun, 18 Dec 2022 23:14:09 +0000
Message-ID: <206779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206779
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `parcel build` in `stdenv.mkDerivation` fails with build log error:
```
Opening `/dev/tty` failed (6): Device not configured
🚨 Build failed.

@parcel/core: Failed to resolve 'src/index.html'
@parcel/resolver-default: Got unexpected undefined.
```
Full log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/7dhi8rs2mmz9aia094k1gahjdjhcy25z-yabyj5dmnl69jdf6a1ac8mvcpl3ib5>
source root is yabyj5dmnl69jdf6a1ac8mvcpl3ib53q-source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Opening `/dev/tty` failed (6): Device not configured
🚨 Build failed.

@parcel/core: Failed to resolve 'src/index.html'
@parcel/resolver-default: Got unexpected undefined

  Error: Got unexpected undefined
      at nullthrows
  (/nix/store/imwm0zd87jj2w573c4ff303ymlr27f32-parcel-2.8.0/lib/node_modules/parcel/node_modules/nu>
      at Object.<anonymous>
  (/nix/store/imwm0zd87jj2w573c4ff303ymlr27f32-parcel-2.8.0/lib/node_modules/parcel/node_modules/@p>
      at Module._compile
  (/nix/store/imwm0zd87jj2w573c4ff303ymlr27f32-parcel-2.8.0/lib/node_modules/parcel/node_modules/v8>
      at Module._extensions..js (node:internal/modules/cjs/loader:1213:10)
      at Module.load (node:internal/modules/cjs/loader:1037:32)
      at NodePackageManager.load
  (/nix/store/imwm0zd87jj2w573c4ff303ymlr27f32-parcel-2.8.0/lib/node_modules/parcel/node_modules/@p>
      at NodePackageManager.requireSync
  (/nix/store/imwm0zd87jj2w573c4ff303ymlr27f32-parcel-2.8.0/lib/node_modules/parcel/node_modules/@p>
      at m.require
  (/nix/store/imwm0zd87jj2w573c4ff303ymlr27f32-parcel-2.8.0/lib/node_modules/parcel/node_modules/@p>
      at require
  (/nix/store/imwm0zd87jj2w573c4ff303ymlr27f32-parcel-2.8.0/lib/node_modules/parcel/node_modules/v8>
      at Object.<anonymous>
  (/nix/store/imwm0zd87jj2w573c4ff303ymlr27f32-parcel-2.8.0/lib/node_modules/parcel/node_modules/@p>


```
### Steps To Reproduce
Steps to reproduce the behavior:
1. A minimal viable parcel "hello world" project (src/index.html, src/index.js and src/styles.css) with vanillla js, a flake.nix with output:
```nix
        packages.default = pkgs.stdenv.mkDerivation {
          name = "my-parcel-app";
          src = ./.;
          buildInputs = [ pkgs.nodePackages.parcel ];
          buildPhase = ''
            # Build the distribution bundle in "dist"
            rm -rf dist
            parcel build ./src/index.html
            cp -R dist/* $out/
          '';
          installPhase = "";
        };
```
3. `nix build`

### Expected behavior
The build to succeed.

### Notify maintainers

@afreakk @mweinelt

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(axel): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Using flakes though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206779
