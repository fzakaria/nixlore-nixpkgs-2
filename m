From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nodePackages.electron-builder
Date: Wed, 27 Sep 2023 08:43:50 +0000
Message-ID: <257606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257606
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`electron-builder` is used in most manually packaged Electron apps in `nixpkgs`, which usually can be found in the project dependencies (`package-lock.json`),
however, if the project uses `electron-packager` (which is undesirable for nixpkgs), we'd need to manually add the dependency, thus having to patch `package-lock.json` which is a lot of unnecessary lines in nixpkgs.

This is how it is usually done, when a local dependency:
```
npm exec electron-builder -- \
      --dir \
      -c.electronDist=${electron}/libexec/electron \
      -c.electronVersion=${electron.version}
```
with this package added to nativeBuildInputs, this should be how it works
```
electron-builder \
      --dir \
      -c.electronDist=${electron}/libexec/electron \
      -c.electronVersion=${electron.version}
```
This won't be used in many projects, as most already have it locally, though I am working on a PR, which does need this, but I don't know how to add things to `nodePackages`

**Metadata**

* homepage URL: https://www.npmjs.com/package/electron-builder
* source URL: https://github.com/electron-userland/electron-builder
* license: mit
* platforms: unix (not sure, probably the platforms of electron, though it might be able to build the app on other platforms too)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257606
