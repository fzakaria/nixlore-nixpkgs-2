From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin-web fails to build on darwin
Date: Mon, 27 Mar 2023 20:46:37 +0000
Message-ID: <223443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223443
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The following fails when attempting to build `jellyfin-web`.
```
nix-env -iA nixpkgs.jellyfin
```
```
building

> jellyfin-web@10.8.8 build:production
> webpack --config webpack.prod.js

npm ERR! code ENOENT
npm ERR! syscall mkdir
npm ERR! path /homeless-shelter
npm ERR! errno -2
npm ERR! enoent ENOENT: no such file or directory, mkdir '/homeless-shelter'
npm ERR! enoent This is related to npm not being able to find a file.
npm ERR! enoent 

npm ERR! Log files were not written due to an error writing to the directory: /homeless-shelter/.npm/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-env -iA nixpkgs.jellyfin
```
### Expected behavior

A successful build on macOS.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Full output of `nix log /nix/store/6dhixdmwafv0qqpa6z3c60mvwzmk4i0c-jellyfin-web-10.8.8.drv`
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/bbsfbkaiq91gnf5ffcyh4gl8r9mqlyc4-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building

> jellyfin-web@10.8.8 build:production
> webpack --config webpack.prod.js

npm ERR! code ENOENT
npm ERR! syscall mkdir
npm ERR! path /homeless-shelter
npm ERR! errno -2
npm ERR! enoent ENOENT: no such file or directory, mkdir '/homeless-shelter'
npm ERR! enoent This is related to npm not being able to find a file.
npm ERR! enoent 

npm ERR! Log files were not written due to an error writing to the directory: /homeless-shelter/.npm/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
Browserslist: caniuse-lite is outdated. Please run:
npx browserslist@latest --update-db

Why you should do it regularly:
https://github.com/browserslist/browserslist#browsers-data-updating
Browserslist: caniuse-lite is outdated. Please run:
  npx browserslist@latest --update-db
  Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
Browserslist: caniuse-lite is outdated. Please run:
  npx browserslist@latest --update-db
  Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
Browserslist: caniuse-lite is outdated. Please run:
  npx browserslist@latest --update-db
  Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
Browserslist: caniuse-lite is outdated. Please run:
  npx browserslist@latest --update-db
  Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
Browserslist: caniuse-lite is outdated. Please run:
  npx browserslist@latest --update-db
  Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
Browserslist: caniuse-lite is outdated. Please run:
  npx browserslist@latest --update-db
  Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
Browserslist: caniuse-lite is outdated. Please run:
  npx browserslist@latest --update-db
  Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
Browserslist: caniuse-lite is outdated. Please run:
  npx browserslist@latest --update-db
  Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
assets by path *.woff2 33.3 MiB 1103 assets
assets by path *.js 11.3 MiB 345 assets
assets by path assets/ 732 KiB 44 assets
assets by path *.png 708 KiB 32 assets
assets by path libraries/ 8.18 MiB 11 assets
assets by path themes/ 1.15 MiB 8 assets
assets by path *.json 2.54 KiB 3 assets
assets by path *.ts 19.3 KiB 2 assets
assets by path *.ico 13.3 KiB 2 assets
assets by path *.gif 3.99 KiB 2 assets
assets by path *.svg 2.2 KiB 2 assets
+ 5 assets
orphan modules 2.99 MiB [orphan] 997 modules
runtime modules 23 KiB 12 modules
modules by path ../../../../../nix/store/28mb9vv0jjk7wgg27z296j0d12yzzcxw-node-dependencies-jellyfin-web-10.8.8/lib/node_modules/ 5.84 MiB (javascript) 33.8 MiB (asset)
  asset modules 45.5 KiB (javascript) 33.8 MiB (asset) 1109 modules
  javascript modules 5.79 MiB 629 modules
modules by path ./ 9.37 MiB (javascript) 28.6 KiB (asset) 511 modules
modules by mime type image/png 696 bytes
  data:image/png;base64,iVBORw0KGgoAAAAN.. 186 bytes [built] [code generated]
  data:image/png;base64,iVBORw0KGgoAAAAN.. 170 bytes [built] [code generated]
  + 2 modules
modules by mime type image/gif 218 bytes
  data:image/gif;base64,R0lGODlhCwAHAIAA.. 110 bytes [built] [code generated]
  data:image/gif;base64,R0lGODlhCwAHAIAA.. 108 bytes [built] [code generated]
+ 8 modules

LOG from InjectManifest
<i> The service worker at serviceworker.js will precache
<i>         1573 URLs, totaling 55.4 MB.

WARNING in libraries/subtitles-octopus-worker-legacy.js is 3.17 MB, and won't be precached. Configure maximumFileSizeToCacheInBytes to change this limit.

WARNING in asset size limit: The following asset(s) exceed the recommended size limit (244 KiB).
This can impact web performance.
Assets: 
  main.jellyfin.bundle.js (1.2 MiB)
  194d1b9ef54d0014b3c4.ttf (311 KiB)
  themes/blueradiance/bg.jpg (933 KiB)
  libraries/subtitles-octopus-worker.js (354 KiB)
  libraries/subtitles-octopus-worker-legacy.js.mem (643 KiB)
  libraries/subtitles-octopus-worker.wasm (1.95 MiB)
  libraries/pdf.worker.js (984 KiB)
  libraries/subtitles-octopus-worker-legacy.js (3.02 MiB)
  libraries/wasm-gen/libarchive.wasm (875 KiB)
  8178.d9e9d927072a0dad9ca8.chunk.js (985 KiB)
  3875.77b33d8f844ad8741fb4.chunk.js (376 KiB)
  265.2e61f14e377ae0f1b989.chunk.js (334 KiB)
  6485.e5e17bf0f2c23359d3a2.chunk.js (279 KiB)

WARNING in entrypoint size limit: The following entrypoint(s) combined asset size exceeds the recommended limit (244 KiB). This can impact web performance.
Entrypoints:
  main (1.2 MiB)
      main.jellyfin.bundle.js


webpack 5.70.0 compiled with 3 warnings in 56365 ms
```
### Notify maintainers

@nyanloutre @minijackson @purcell @jojosch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(lloeki): `""`
 - channels(root): `"nixpkgs-22.11-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223443
