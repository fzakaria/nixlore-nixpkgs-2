From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uharfbuzz: fix on Darwin
Date: Wed, 22 Jun 2022 17:09:28 +0000
Message-ID: <178359.c1163395029@nixpkgs.nixlore.dev>
In-Reply-To: <178359@nixpkgs.nixlore.dev>
References: <178359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178359#issuecomment-1163395029
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ApplicationServices` seems to be invalid for `x86_64-linux`. Bisect says this commit broke `diffoscope` on `staging` as:

```
$ nix build -f. diffoscope
error: Package ‘apple-framework-ApplicationServices’ in /tmp/d/nixpkgs/pkgs/os-specific/darwin/apple-sdk/default.nix:182 is not supported on ‘x86_64-linux’, refusing to evaluate.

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
(use '--show-trace' to show detailed location information)
```
