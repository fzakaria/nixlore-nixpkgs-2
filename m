From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Tue, 01 Sep 2020 05:15:13 +0000
Message-ID: <96180.rc480823603@nixpkgs.nixlore.dev>
In-Reply-To: <96180.rc480109882@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.rc480109882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r480823603
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -54,27 +70,24 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  # Sometimes, tests fail on CI (ofborg) & hydra without this
> +  CARGO_TEST_ARGS = "--exclude sequoia-store";
>  
> +  # Without this, the examples won't build
>    postPatch = ''
> -    # otherwise, the check fails because we delete the `.git` in the unpack phase
> -    substituteInPlace openpgp-ffi/Makefile \
> -      --replace 'git grep' 'grep -R'

Correct. But, note the (harmless?) errors you get without it at the beginning:

```
unpacking sources
unpacking source archive /nix/store/b7h3ypagny9sz9y50kl2a0bdvywmvf3m-sequoia
source root is sequoia
unpacking source archive /nix/store/nsijfzfig03h0vdlabdw0xlkmlf708ny-sequoia-0.19.0-vendor.tar.gz
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file sequoia/tool/tests/sq-sign.rs
patching sources
Validating consistency between /build/sequoia/Cargo.lock and /build/sequoia-0.19.0-vendor.tar.gz/Cargo.lock
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/j206pskg2yzyla1cnfrb9kb5n5bfvjgm-bash-4.4-p23/bin/bash PREFIX=/nix/store/42wx89vypywfm2qpvwb68zkmqgcpcxsl-sequoia-0.19.0 build-release
make -Copenpgp-ffi build-release
fatal: not a git repository (or any of the parent directories): .git
make[1]: Entering directory '/build/sequoia/openpgp-ffi'
```

Upstream seems to be relying on this in some way. I also would like to avoid the scenario where in future releases, lacking a`.git` directory will lead to errors making the build fail.
