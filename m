From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: .pc files should not contain /usr paths
Date: Sat, 22 Apr 2023 01:17:17 +0000
Message-ID: <224119.c1518455959@nixpkgs.nixlore.dev>
In-Reply-To: <224119@nixpkgs.nixlore.dev>
References: <224119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224119#issuecomment-1518455959
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkg-config --list-all` ... empty output

Ah, I guess we need to move `$out/pkg-config` to [`$out/lib/pkg-config`](https://github.com/NixOS/nixpkgs/blob/e025c6f560d19c5c72bfcc770bb5e9d18295d0d4/pkgs/build-support/pkg-config-wrapper/setup-hook.sh#L16-L17) for pkg-config setup hooks to pick these up automatically. E.g. once you enter `mkShell { packages = [ pkg-config ]; buildInputs = [ zlib ]; }`, `PKG_CONFIG_PATH` should already be extended with a path to `zlib.pc`'s directory

You can do this with `mv` and in the same `installPhase`

> But another issue is that unlike `sed`, `substituteInPlace` does not support regular expressions it seems

Yes, and these `.pc` files include the cuda version (e.g. `11.7`) which is different e.g. for `cudaPackages_11_7` and `cudaPackages_11_8`. It would be better to do without sed, but we also don't want to overcomplicate things without good reason

> Is the sed imperative solution?

Yes, and in fact a lot of nixpkgs is (managed) "imperative". A way to think about this is that Bash is the effect system for the purely-functional Nix. Of course, we do prefer declarative solutions

> `with import <nixpkgs> {};`

Note that `<nixpkgs>` is impure and it resolves into the channel your system is configured to follow (you can just enter `nix repl` and see what `<nixpkgs>` evaluates to). In particular, this way you won't see the effect of the changes you made to cuda packages. You'll have to import the particular nixpkgs revision you're working on, e.g. you can enter its directory and `import ./. { ... }`

> `$ export NIXPKGS_ALLOW_UNFREE=1`

Yes, and note that this also only works because `nix-shell` (unlike the new `nix shell`, which may be confusing) is impure and reads environment variables. As the message suggests, you can also just `import <nixpkgs> { config.allowUnfree = true; }` if you like, instead of relying on environment variables

> OK so we move on and leave this for later. I am not familiar with overrides.nix

The file itself is specific to our cuda packages, but the mechanisms are common in nixpkgs. One is `overrideAttrs` which lets you modify which arguments end up going into [`mkDerivation`](https://github.com/NixOS/nixpkgs/blob/3c4d1ef08a9b23a5467bb46d5aa1922f2d9628dc/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix#L15). For example, in `build-cuda-redist-package.nix` we already pass the attribute ["meta"](https://github.com/NixOS/nixpkgs/blob/3c4d1ef08a9b23a5467bb46d5aa1922f2d9628dc/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix#L54-L58) to `mkDerivation`, but that meta doesn't include `pkgConfigModules`. For `testMetaPkgConfig` to work we need to piggyback that attribute, and we need to piggyback different values for different cuda packages. This is what we can do in `overrides.nix`:
```nix
  cuda_cudart = prev.cuda_cudart.overrideAttrs (oldAttrs: {
    meta = oldAttrs.meta // {
        pkgConfigModules = [ "cuda" "cudart" ];
    };
  });
```
Here, `oldAttrs` will be the exact same dictionary we've defined in `build-cuda-redist-packages.nix`, but the dictionary that final `mkDerivation` will see will have `meta` replaced with one that additionally has `pkgConfigModules`.

_Extra info that you can totally live without. There are, in fact, two mechanisms at play here, and the second has to do with where `prev` and `final` variables come from in that file. As you can guess `prev.cuda_cudart` refers to an intermediate version of the cudart derivation that hasn't been embellished with `meta.pkgConfigModules` yet and that will never in fact get fully evaluated or built. The `prev` itself is an intermediate version of the `cudaPackages` dictionary_

> Oh, then can we make a small hello-world cuda program to test if this works?

Yes, that would be the reasonable next step once we get `pkg-config` working "automatically"

> I open the linked JSON file published by nvidia and I see the relative paths which seem to be important to make the package functional

Aha, maybe I should have pointed out that this is somewhat specific to how we handle cudatoolkit, which is unlike "normal" Nix packages: we don't have access to sources, so we download pre-built binaries from [nvidia](https://developer.download.nvidia.com/compute/cuda/redist/) and ensure that they can be used within nixpkgs. We do so in a semi-automated manner by re-using these [jsons](https://developer.download.nvidia.com/compute/cuda/redist/redistrib_12.0.0.json) in the nix expression
