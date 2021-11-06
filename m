From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nassl: improve overridden openssl versions
Date: Sat, 06 Nov 2021 23:02:13 +0000
Message-ID: <144939.r799482118@nixpkgs.nixlore.dev>
In-Reply-To: <144939@nixpkgs.nixlore.dev>
References: <144939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144939#pullrequestreview-799482118
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144939` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python38Packages.nassl
- python38Packages.sslyze
- python39Packages.nassl
- python39Packages.sslyze
- sslyze
```
nix-build -A python3Packages.nassl
error: Package ‘openssl-1.0.2e’ in /home/thiagoko/Projects/nixpkgs/pkgs/development/libraries/openssl/default.nix:171 is marked as insecure, refusing to evaluate.


       Known issues:
        - Support for OpenSSL 1.0.2 ended with 2019.

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

       b) for `nixos-rebuild` you can add ‘openssl-1.0.2e’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "openssl-1.0.2e"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘openssl-1.0.2e’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "openssl-1.0.2e"
              ];
            }
(use '--show-trace' to show detailed location information)
```
