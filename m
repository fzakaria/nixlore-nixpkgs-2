From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn2nix: support yarn v2 and yarn v3
Date: Wed, 15 Jun 2022 14:03:48 +0000
Message-ID: <177762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177762
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[Yarn's PnP mode](https://yarnpkg.com/features/pnp) is really similar to Nix and it would be great if yarn2Nix supported it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In a new directory, create `.yarnrc.yml`:
   ```
   enableGlobalCache: true
   
   nmMode: hardlinks-global
   
   nodeLinker: pnp
   ```
2. create `package.json`:
   ```
   {
     "name": "yarntest",
     "packageManager": "yarn@3.2.1",
     "dependencies": {
       "bcrypt": "*"
     }
   }
   ```
3. Run `corepack yarn`
4. Run `yarn2nix` => crashes

### Expected behavior

Nix derivations that create a PnP compatible build.

There's a `.pnp.cjs` file that implements the resolution strategy and has the dependency hashes hardcoded; hashes and system-local binaries under .yarn/; and then a per-user hashed cache of the original modules under `~/.yarn/berry/cache`.

Node.js needs to be wrapped so it loads the `.pnp.cjs` file as a module.

### Additional context

When running Node.js in ESM mode, it needs an ESM loader instead of the pnp file, but the principle is the same.

Currently multiple loaders can't be composed. Node.js master can already chain multiple loaders, but that hasn't been released yet, and the loaders can't be loaded by previous loaders. This is called `ambient loaders` and [is being discussed](https://mtngs.io/nodejs/loaders-team/Sxm3l5V6GgM.html).

So using this to package ESM apps is not yet possible but should be.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177762
