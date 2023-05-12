From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Fri, 12 May 2023 17:58:06 +0000
Message-ID: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Issue description

We have [`buildNpmPackage`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#buildnpmpackage-javascript-buildnpmpackage) for `package-lock.json`, and [`mkYarnPackage`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#mkyarnpackage-javascript-yarn2nix-mkyarnpackage) for `yarn.lock`.

However we currently have no tooling available in nixpkgs to build JS packages that make use of `pnpm-lock.yaml`.

# Proposed solution

Add support to `pnpm-lock.yaml` through e.g: `mkPnpmPackage`.

# Alternatives

I [have packaged](#224216) [`pnpm-lock-export`](https://github.com/cvent/pnpm-lock-export) for use in packaging the next version of Woodpecker's front-end in my personal configuration with the available tooling. 
Unfortunately that tools [does not support the latest version of the lock file](https://github.com/cvent/pnpm-lock-export/blob/8107d6e249525ad74bd1ce59ae3dfa5b48e17197/src/pnpm/index.ts#LL7C7-L7C47), so it was quickly made useless for my usage once upstream updated their repo...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231513
