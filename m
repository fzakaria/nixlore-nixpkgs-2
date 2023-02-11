From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages: Improve unsupported throws
Date: Sat, 11 Feb 2023 19:12:29 +0000
Message-ID: <215721.c1426856654@nixpkgs.nixlore.dev>
In-Reply-To: <215721@nixpkgs.nixlore.dev>
References: <215721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215721#issuecomment-1426856654
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because only hydra cares for that attribute and when you try to build a package where your system is not part of `meta.platforms` you'll get an evaluation error for the `src`. Not sure if that is better?

That's not true. If `meta.platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ]` then the error message is
```
$ nix-build -A tts --system aarch64-linux
error: Package ‘python3.10-torch-1.13.1’ in /home/rschuetz/devel/nixpkgs/pkgs/development/python-modules/torch/bin.nix:71 is not supported on ‘aarch64-linux’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
The problem is that `python3Packages.tts` sets `meta.platforms` to too broad a value.
