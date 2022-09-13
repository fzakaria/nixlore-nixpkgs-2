From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Tue, 13 Sep 2022 21:51:44 +0000
Message-ID: <189539.c1245988863@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1245988863
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some new changes ~~(in excruciating detail that nobody asked for)~~!

## `fetchNpmDeps`
- **Cache index files are now valid**: Previously, the generated cache index files were invalid (missed some fields plus I used the wrong hash algorithm to hash the entry itself), but this was never caught because [pactote](https://github.com/npm/pacote) (the package that does nom's fetching) sidesteps the index files whenever the integrity of the cached file is known, because the cache is content-addressed. Git dependencies are the only ones that were affected by this, but these are now working! 🎉
  - I've included a test to make sure these don't break in the future.
- `fetch-npm-deps` is now `prefetch-npm-deps` to keep in line with how other fetchers are named.
- `prefetch-npm-deps` now copies the `package-lock.json` on its own, so the output of it will be 100% functional.
  - I still need to re-add the prefetch/print hash function.
- npm lockfiles can apparently include multiple hashes for a single package (no, I don't know why -- I just stumbled upon it randomly). This is now supported.
- `meta` has been added to `prefetch-npm-deps`.

## `buildNpmPackage`
- The `makeCacheWritable` option was added, which copies the cache to a location where it can be written to by npm.
  - This should not be enabled in most scenarios, and is really only useful when making use of Git dependencies.
- **More diagnostics were added**, making the developer experience a lot more painless. ✨
  - For example, when `npm ci` fails, the user is given some possible reasons (well, only one at the moment) it may have failed, and how to fix it.
- `npmBuildHook` now handles not setting `npmBuildScript` more gracefully, instead of deferring to the default `buildPhase`.
- `npmSetupHook` (the function within the already properly named hook) was renamed to `npmConfigHook`, which makes its naming consistent with every other instance of it.
- `npm prune --omit dev` is now executed in `npmInstallHook`.
- All hooks can now be disabled by setting their respective `*Phase` variable.
  - I should also *probably* add `dont*` variables for all of them, but not really sure.
