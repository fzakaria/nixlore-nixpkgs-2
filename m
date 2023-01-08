From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: create-elm-app: error when trying to start development server
Date: Sun, 08 Jan 2023 10:48:16 +0000
Message-ID: <209668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209668
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running `elm-app start` after creating a new project fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new create-elm-app project (since [`create-elm-app` is broken](https://github.com/NixOS/nixpkgs/issues/126916), you can work around it by `cp`ing the create-elm-app template directory)
2. Run `elm-app start`
3. You’ll get the following error:

```
Starting the development server...

Error: error:0308010C:digital envelope routines::unsupported
    at new Hash (node:internal/crypto/hash:71:19)
    at Object.createHash (node:crypto:133:10)
    at module.exports (/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/util/createHash.js:135:53)
    at NormalModule._initBuildHash (/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/NormalModule.js:417:16)
    at handleParseError (/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/NormalModule.js:471:10)
    at /nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/NormalModule.js:503:5
    at /nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/NormalModule.js:358:12
    at /nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/loader-runner/lib/LoaderRunner.js:373:3
    at iterateNormalLoaders (/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/loader-runner/lib/LoaderRunner.js:214:10)
    at iterateNormalLoaders (/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/loader-runner/lib/LoaderRunner.js:221:10)
/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/scripts/start.js:11
  throw err;
  ^

Error: error:0308010C:digital envelope routines::unsupported
    at new Hash (node:internal/crypto/hash:71:19)
    at Object.createHash (node:crypto:133:10)
    at module.exports (/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/util/createHash.js:135:53)
    at NormalModule._initBuildHash (/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/NormalModule.js:417:16)
    at /nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/NormalModule.js:452:10
    at /nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/webpack/lib/NormalModule.js:323:13
    at /nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/loader-runner/lib/LoaderRunner.js:367:11
    at /nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/loader-runner/lib/LoaderRunner.js:233:18
    at context.callback (/nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/loader-runner/lib/LoaderRunner.js:111:13)
    at /nix/store/1chp9xbv27ny3c9bwbgj6bgfa6xyr7sj-create-elm-app-5.22.0/lib/node_modules/create-elm-app/node_modules/babel-loader/lib/index.js:59:103 {
  opensslErrorStack: [ 'error:03000086:digital envelope routines::initialization error' ],
  library: 'digital envelope routines',
  reason: 'unsupported',
  code: 'ERR_OSSL_EVP_UNSUPPORTED'
}

Node.js v18.12.1
```

### Expected behavior
The development server starts.

### Additional context

Here’s the flake.nix I’m using (I’m on nixpkgs commit 8c54d842d9544361aac5f5b212ba04e4089e8efe):

```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/release-22.11";
  outputs = { self, nixpkgs }: let
    pkgs = import nixpkgs { system = "x86_64-linux"; };
  in {
    devShell.x86_64-linux = pkgs.mkShell {
      packages = [
        pkgs.elmPackages.elm
        pkgs.elmPackages.create-elm-app
      ];
    };
  };
}
```

### Notify maintainers
@turboMaCk 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.20230105.046e976`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(sephi): `""`
 - channels(root): `"nixos-22.05, nixos-hardware, nixos-unstable, taxi"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209668
