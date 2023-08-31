From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: build from source
Date: Thu, 31 Aug 2023 01:38:10 +0000
Message-ID: <252307.c1700208025@nixpkgs.nixlore.dev>
In-Reply-To: <252307@nixpkgs.nixlore.dev>
References: <252307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252307#issuecomment-1700208025
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original description, detailing old problems which have since been resolved or mitigated.
Needing help packaging this from source. I have added the [electron fork](https://github.com/castlabs/electron-releases) from CastLabs with Widevine support, but I can't figure out how to actually use it.

I have left comments in the derivation, if anyone is willing to help, look at those.

I have tried many things with `package-lock.json` and I always seem to get the message
```
> Error: Git dependency node_modules/electron contains install scripts, but has no lockfile, which is something that will probably break. Open an issue if you can't feasibly patch this dependency out, and we'll come up with a workaround.
```
So I have tried adding `forceGitDeps = true` but of course that results in other problems.

Pinging @lilyinstarlight

---

Errors in the original message are gone, for now Not sure if my fixes are correct but @lilyinstarlight said they "sound good" from the overview I gave.

New problems:

The [register-scheme](https://devsnek/node-register-scheme) package is really old, and the builder fails to find it in cache. Checking the URL it gives for the registry shows that it is indeed there. I assume this is crops up because the Node version used in 2018 had a significantly different format for `package-lock.json`.
```
error: builder for '/nix/store/rzl1xj6h2zhqs4clyr2sbx6m8wrjywxk-node-register-scheme-2018-08-18_unstable.drv' failed with exit code 1;
       last 20 log lines:
       > > register-scheme@0.0.2 build
       > > node-gyp build
       >
       > gyp info it worked if it ends with ok
       > gyp info using node-gyp@9.3.1
       > gyp info using node@18.17.1 | linux | x64
       > gyp info spawn make
       > gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
       > make: Entering directory '/build/source/build'
       > make: Nothing to be done for 'all'.
       > make: Leaving directory '/build/source/build'
       > gyp info ok
       > Finished npmBuildHook
       > installing
       > Executing npmInstallHook
       > invalid type nullinvalid type nullnpm ERR! code ENOTCACHED
       > npm ERR! request to https://registry.npmjs.org/bindings failed: cache mode is 'only-if-cached' but no cached response is available.
       >
       > npm ERR! A complete log of this run can be found in: /build/.npm/_logs/2023-08-31T01_29_27_454Z-debug-0.log
       >
       For full logs, run 'nix log /nix/store/rzl1xj6h2zhqs4clyr2sbx6m8wrjywxk-node-register-scheme-2018-08-18_unstable.drv'.
```
