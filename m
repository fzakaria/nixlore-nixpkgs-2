From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 0.12.0 -> 1.0.1
Date: Sun, 02 Apr 2023 10:09:23 +0000
Message-ID: <224319.c1493287248@nixpkgs.nixlore.dev>
In-Reply-To: <224319@nixpkgs.nixlore.dev>
References: <224319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224319#issuecomment-1493287248
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build on darwin-x86_64:

```
src/extension.ts → dist...
created dist in 1.1s

> podman-desktop@0.13.0 build:extensions:kind
> cd ./extensions/kind && npm run build


> kind@0.0.1 build
> tsc && node ./scripts/build.js


> podman-desktop@0.13.0 build:extensions:registries
> cd ./extensions/registries && npm run build


> registries@0.0.1 build
> rollup --bundleConfigAsCjs --config rollup.config.js --compact --environment BUILD:production  && node ./scripts/build.js


src/extension.ts → dist...
created dist in 888ms
✨  Done in 88.31s.
yarn run v1.22.19
$ /private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/.bin/electron-builder --dir --config .electron-builder.config.cjs -c.electronDist=/nix/store/6n027zxcxkcbhxm5cskqfn5vjapvlhvq-ele>
  • electron-builder  version=23.6.0 os=22.3.0
  • loaded configuration  file=/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/.electron-builder.config.cjs
  • description is missed in the package.json  appPackageFile=/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/package.json
  • author is missed in the package.json  appPackageFile=/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/package.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=darwin arch=x64 electron=23.1.1 appOutDir=dist/mac
  • copying Electron  source=/nix/store/6n027zxcxkcbhxm5cskqfn5vjapvlhvq-electron-23.1.1/lib/electron/Electron.app destination=/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/dist/mac/Electron>
  ⨯ corrupted Electron dist  failedTask=build stackTrace=Error: corrupted Electron dist
    at Object.createMacApp (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/app-builder-lib/src/electron/electronMac.ts:90:11)
    at beforeCopyExtraFiles (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/app-builder-lib/src/electron/ElectronFramework.ts:86:5)
    at MacPackager.doPack (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/app-builder-lib/src/platformPackager.ts:285:7)
    at MacPackager.pack (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:192:7)
    at Packager.doBuild (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/app-builder-lib/src/packager.ts:441:9)
    at Object.executeFinally (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager._build (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/app-builder-lib/src/packager.ts:376:31)
    at Packager.build (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/app-builder-lib/src/packager.ts:337:12)
    at Object.executeFinally (/private/tmp/nix-build-podman-desktop-0.13.0.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
