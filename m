From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipr: 0.0.15 -> 0.0.16; fixes build
Date: Sat, 06 Nov 2021 15:52:44 +0000
Message-ID: <144891.c962470977@nixpkgs.nixlore.dev>
In-Reply-To: <144891@nixpkgs.nixlore.dev>
References: <144891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144891#issuecomment-962470977
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 144891` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:
> 
> Huh... Strange that this package is marked as broken on macOS thinking . Not seeing anything in the code.

Ah ok, it is a dependency:

```
$ nix-build -A pipr
error: Package ‘libcap-2.49’ in /Users/thiagoko/Projects/nixpkgs/pkgs/os-specific/linux/libcap/default.nix:59 is not supported on ‘x86_64-darwin’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

Going to merge them.
