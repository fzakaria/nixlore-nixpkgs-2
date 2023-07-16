From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: copy package.json to support phoenix builds
Date: Sun, 16 Jul 2023 21:12:15 +0000
Message-ID: <240354.c1637191237@nixpkgs.nixlore.dev>
In-Reply-To: <240354@nixpkgs.nixlore.dev>
References: <240354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240354#issuecomment-1637191237
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried `mixRelease`? [According to the docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/beam.section.md#mix--erlangmk-build-tools-other), that's the function to use for applications, whereas `buildMix` is for libraries.

Yes, I'm using `mixRelease` but with `mix2nix` generation which depends on `buildMix` to handle all the mix dependencies.

Your example uses `fetchMixDeps` that includes the package.json file, but is a single bundled FOD, which means all mix dependencies have to be rebuilt as a unit. Using `mix2nix` splits the dependencies into separate derivations which can be re-used individually, and shared between projects.

Here's an example of a working Phoenix app, also note that tailwind and esbuild are in nixpkgs.

```nix
{
  lib,
  beamPackages,
  esbuild,
  tailwindcss,
}:
beamPackages.mixRelease {
  pname = "sower";
  version = "0.0.1-dev";

  src = ./.;

  mixNixDeps = import ./mix.nix {
    inherit lib beamPackages;
    overrides = _: prev: {
      phoenix = prev.phoenix.overrideAttrs (
        old: {
          postInstall = ''
            cp -v package.json "$out/lib/erlang/lib/${old.name}"
          '';
        }
      );
      phoenix_html = prev.phoenix_html.overrideAttrs (
        old: {
          postInstall = ''
            cp -v package.json "$out/lib/erlang/lib/${old.name}"
          '';
        }
      );
      phoenix_live_view = prev.phoenix_live_view.overrideAttrs (
        old: {
          postInstall = ''
            cp -v package.json "$out/lib/erlang/lib/${old.name}"
          '';
        }
      );
    };
  };

  postBuild = ''
    # prevent mix from trying to download binaries
    ln -sfv ${lib.getExe esbuild} _build/esbuild-linux-x64
    ln -sfv ${lib.getExe tailwindcss} _build/tailwind-linux-x64

    # find deps where mixNixDeps puts them
    export ELIXIR_DEPS_PATH="$PWD/_build/$MIX_ENV/lib"
    mix assets.deploy --no-deps-check
  '';
}
```
