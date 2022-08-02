From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops fails to build.
Date: Tue, 02 Aug 2022 14:37:18 +0000
Message-ID: <147034.c1202714107@nixpkgs.nixlore.dev>
In-Reply-To: <147034@nixpkgs.nixlore.dev>
References: <147034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147034#issuecomment-1202714107
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p nixops --run `nixops --help`
```
still fails:

```
error: Package ‘python2.7-pyjwt-1.7.1’ in /nix/store/9sjqcal2d824lcy2jcriwzl0av1xfn97-nixpkgs-src/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix:108 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2022-29217

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘python2.7-pyjwt-1.7.1’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "python2.7-pyjwt-1.7.1"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘python2.7-pyjwt-1.7.1’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "python2.7-pyjwt-1.7.1"
              ];
            }
(use '--show-trace' to show detailed location information)
```
