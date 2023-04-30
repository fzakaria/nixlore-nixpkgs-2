From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.emmet-ls: init at 0.3.0
Date: Sun, 30 Apr 2023 23:05:28 +0000
Message-ID: <178737.c1529161135@nixpkgs.nixlore.dev>
In-Reply-To: <178737@nixpkgs.nixlore.dev>
References: <178737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178737#issuecomment-1529161135
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying to package this as an overlay
```nix
final: prev:
{
  "emmet-ls" = prev.buildNpmPackage rec {
    pname = "emmet-ls";
    version = "0.3.1";
    src = prev.fetchFromGitHub {
      owner = "aca";
      repo = pname;
      rev = "d644b4e56235fd760e1af8ee2a6dad5f3e449f1f";
      hash = "sha256-EocgRF0pW/iNLiUxDRa9MoAMFLWeuMmYroXz91HiNos=";
    };
    npmDepsHash = "sha256-azK0KGPo1r3jJA87E1QNnj54KMxCmBnh6wcagwSU6Fo=";
    npmPackFlags = [ "--ignore-scripts" ];
    npmFlags = [ "--legacy-peer-deps" ];
    makeCacheWritable = true;
  };
}
```
however, there is some trouble with installing dependencies about having no cache available. Here is the log

```
$ nix log /nix/store/1sd4myp03z8ndgmm6shz8k45r5f9v0pj-emmet-ls-0.3.1.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wibvz8brkckbdvjc58w461bhyqjggy1q-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/3da1f91dfq3hpvz7whl09j4kz28qgvvg-emmet-ls-0.3.1-npm-deps/package-lock.json
Making cache writable
Installing dependencies
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/@types%2fnode failed: cache mode is 'only-if-cached' but no cached response is available.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/cache/_logs/2023-04-30T22_58_30_256Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

I am unsure if this is an npm issue.
