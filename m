From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 09 Nov 2022 23:29:09 +0000
Message-ID: <189539.c1309535684@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1309535684
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I would not have found this if it wasn't merged today, and it was exactly what I needed for a new package (etherpad-lite) that just wasn't going to work with node2nix. Leaving some feedback here from my experiments, lmk if you'd rather collect this somewhere else. Ordered from most important (bugs -> missing features) to least important (docs/confusion -> notes):

- I think there's an issue with OldPackage -> Package conversion where a dependency with `bundled: true` (and thus no resolved/integrity) can take precedence on a dependency declaring resolved/integrity, which causes packages to be missing from cache. I've hack-patched this locally in the Cargo code by skipping OldPackage objects with bundled: true, and it seems to work. You can check for `fast-deep-equal` in etherpad-lite's package-lock.json for an example.

- If a dependency's version is a git URL (e.g. "https://github.com/mapbox/node-sqlite3#593c9d498be2510d286349134537e3bf89401c4a") npm install tries to use git and contact the remote (in the main derivation, not the fixed output deps one):
  ```
  Installing dependencies
  npm ERR! Error while executing:
  npm ERR! /nix/store/86vv52z14rp30rdw0jpyadspf4ii4psb-git-2.38.1/bin/git ls-remote -h -t https://github.com/mapbox/node-sqlite3.git
  npm ERR!
  npm ERR! fatal: unable to access 'https://github.com/mapbox/node-sqlite3.git/': Could not resolve host: github.com
  ```
  Using "codeload.github.com" URLs in the package-lock.json fixes that, but I'm not sure why :)

- The current npm-install-hook does not work with npm v6, it doesn't support --omit. Instead it's very confused at the "dev" on the command line and tries to ask the registry about it :P
  ```
  npm ERR! code ENOTCACHED
  npm ERR! request to https://registry.npmjs.org/dev failed: cache mode is 'only-if-cached' but no cached response available.
  ```
  Doing instead `NODE_ENV=production npm prune` should be equivalent and work on both v6 and v8.

- The `npm prune` seems to have another weird issue where it can't find something from the cache which worked fine for all prior npm invocations. In my case:
  ```
  npm ERR! request to https://codeload.github.com/mapbox/node-sqlite3/tar.gz/593c9d498be2510d286349134537e3bf89401c4a failed: cache mode is 'only-if-cached' but no cached response available.
  ```
  For now I've disabled the "npm prune" until I can figure out what's going on. This happens to also be a package that needs to be node-gyp built, so maybe this has something to do with it.

- fetchNpmDeps does not currently handle URLs like "github:user/repo#rev" which are apparently valid for npm. I worked around this with a patch to rewrite these to "https://github.com/user/repo#rev" in the src's package-lock.json, but the Rust code should likely take care of that instead.

- I hit this in the `npm ci` phase:
  ```
  npm WARN old lockfile The package-lock.json file was created with an old version of npm,
  npm WARN old lockfile so supplemental metadata must be fetched from the registry.
  npm WARN old lockfile
  npm WARN old lockfile This is a one-time fix-up, please be patient...
  ```
  Which obviously fails because this is not in the fixed output derivation anymore. I worked around this by overriding `nodejs = nodejs-14_x;` but I wonder if this could be handled better (either by doing the requisite package-lock massaging in the fixed output derivation, or better diagnostics/error messages).

- `nativeBuildInputs = [ python3 ];` needs to be manually added if a package requires a node-gyp build. I don't know if that's good or bad or just needs to be documented, just making a note of it in case it's not a deliberate decision.
- The error message when `npm build` fails should likely mention `dontNpmBuild`, I had to dig it up from the hook's source code. That should probably be more documented.

- This new buildNpmPackage seems like it completely obsoletes `applications/version-management/sourcehut/fetchNodeModules.nix` by doing the same thing better :-) Yay for less custom "frameworks" in nixpkgs.

I'm super excited to see something making nodejs/npm app packaging in nixpkgs better! Let me know if any of my previous points are unclear and if I can help with repro or anything. https://gist.github.com/delroth/e7b67c8cc514a9de62f6c53656d1c96a is my current draft package with which I found these issues :)
