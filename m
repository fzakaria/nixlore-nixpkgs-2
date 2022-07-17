From: "pecigonzalo" <pecigonzalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Sun, 17 Jul 2022 08:55:41 +0000
Message-ID: <175875.c1186450277@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1186450277
X-GitHub-Login: pecigonzalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how it would be done, but it would be nice if there was some standard workaround for this since so many packages have `pyopenssl` as a dependency, including things like Kitty which is one of the most popular terminal emulators. I've implemented a manual workaround in my own config, but it would be nice if folks less familiar with Nix don't end up updating their channels and running into issues with important packages like Kitty.

Maybe something less radical like
```
python3 = prev.python3.override {
    packageOverrides = python-self: python-super: {
      pyopenssl = python-super.pyopenssl.overrideAttrs (oldAttrs: {
        meta.broken = false;
      });
    };
  };
```

Since I use Flakes and have several "overlays" with the other channels I use, I had to override it like this:

```
final: prev:
let
  isSillicon = prev.stdenv.hostPlatform.isDarwin
    && prev.stdenv.hostPlatform.isAarch64;
in
if isSillicon then {
  pkgs-stable = prev.pkgs-stable //
    {
      python3 = prev.pkgs-stable.python3.override {
        packageOverrides = python-final: python-prev: {
          pyopenssl = python-prev.pyopenssl.overrideAttrs (oldAttrs: {
            meta.broken = false;
          });
        };
      };
    };
} else { }
```

- `prev.pkgs-stable` is essentially `inputs.nixpkgs-22-05`
- I use `prev.pkgs-stable.python3`  as my global Python
