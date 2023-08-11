From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages.pwntools: init at 1.2.1
Date: Fri, 11 Aug 2023 01:38:05 +0000
Message-ID: <248375.c1674119862@nixpkgs.nixlore.dev>
In-Reply-To: <248375@nixpkgs.nixlore.dev>
References: <248375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248375#issuecomment-1674119862
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a result of the command `nix-shell -I nixpkgs=. -p "ruby_2_7.withPackages (ps: with ps; [pwntools])" --pure`

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /Users/hanjeongjun/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /Users/hanjeongjun/projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:347:7:

          346|       depsHostHost                = lib.elemAt (lib.elemAt dependencies 1) 0;
          347|       buildInputs                 = lib.elemAt (lib.elemAt dependencies 1) 1;
             |       ^
          348|       depsTargetTarget            = lib.elemAt (lib.elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘ruby-2.7.8’ in /Users/hanjeongjun/projects/nixpkgs/pkgs/development/interpreters/ruby/default.nix:297 is marked as insecure, refusing to evaluate.


       Known issues:
        - This Ruby release has reached its end of life. See https://www.ruby-lang.org/en/downloads/branches/.

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘ruby-2.7.8’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "ruby-2.7.8"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘ruby-2.7.8’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "ruby-2.7.8"
              ];
            }
```

`NIXPKGS_ALLOW_INSECURE=1 nix-shell -I nixpkgs=. -p "ruby_2_7.withPackages (ps: with ps; [pwntools])" --pure` works. I can get a shell of it.
