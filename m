From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ENOTCACHED` error on bumped `homepage-dashboard` NPM package
Date: Tue, 01 Aug 2023 15:21:19 +0000
Message-ID: <246586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246586
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to do a version bump on a package I maintain, `homepage-dashboard`. I've gone through a couple of iterations with the package already, but this time I'm bumping into a build issue I can't seem to get around.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout my fork: `git clone -b homepage-dashboard-0.6.25 https://github.com/jnsgruk/nixpkgs`
2. Try to build the package: `nix build -L .#legacyPackages.homepage-dashboard`

The commit where I've bumped the version is here: https://github.com/jnsgruk/nixpkgs/commit/98f05d22e91972306764ecde63ac2752138ca991

### Expected behavior
Rebuild the package with the new version.

### Screenshots
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8m4cw906wq85xzdm4xd34388wblr8aix-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/20db4b2zy71y20s01liq7r8xw381zxbj-homepage-dashboard-0.6.25-npm-deps/package-lock.json
Installing dependencies
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/gamedig failed: cache mode is 'only-if-cached' but no cached response is available.

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/20db4b2zy71y20s01liq7r8xw381zxbj-homepage-dashboard-0.6.25-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

### Notify maintainers

@NixOS/node 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.02 MiB download, 0.05 MiB unpacked):
  /nix/store/jlx0nh7j7lfsi1sfjlvsp7f0bfjgnnaf-nix-info
  /nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux
copying path '/nix/store/jlx0nh7j7lfsi1sfjlvsp7f0bfjgnnaf-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.11 (Tapir), 23.11.20230731.fb94249`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/qxgp86sdhxwzj0k89kz2aaw0xw7d8f6i-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246586
