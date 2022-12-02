From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Fri, 02 Dec 2022 00:43:50 +0000
Message-ID: <204023.c1334625258@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1334625258
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, cross-compilation is not working:

```
$ nix build .#pkgsCross.aarch64-multiplatform.mons
error: Package ‘python-2.7.18’ in /nix/store/4ns3zd77y2wpmsrraakp6237388pxpvf-source/pkgs/development/interpreters/python/cpython/2.7/default.nix:329 is marked as insecure, refusing to evaluate.


       Known issues:
        - Python 2.7 has reached its end of life after 2020-01-01. See https://www.python.org/doc/sunset-python-2/.

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘python-2.7.18’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "python-2.7.18"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘python-2.7.18’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "python-2.7.18"
              ];
            }
(use '--show-trace' to show detailed location information)
```

This is independent if my patch is applied or not. I am assuming there is something in the cross-compilation bootstrap depending on `python27`.
