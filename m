From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.git-annex: Add shellPath for the git-annex-shell.
Date: Sun, 20 Feb 2022 09:22:04 +0000
Message-ID: <161002.c1046196666@nixpkgs.nixlore.dev>
In-Reply-To: <161002@nixpkgs.nixlore.dev>
References: <161002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161002#issuecomment-1046196666
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn’t really matter, you can check if it works without building by checking the attribute. Merging into master is also an alternative for now.

> On 20. Feb 2022, at 09:17, Dennis Gosnell ***@***.***> wrote:
> 
> ﻿
> Uh-oh, it looks like git-annex doesn't currently build on haskell-updates:
> 
> $ nix-build -A git-annex
> error: Package ‘hslua-module-version-1.0.1’ in /home/illabout/git/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:141350 is marked as broken, refusing to evaluate.
> 
>        a) To temporarily allow broken packages, you can use an environment variable
>           for a single invocation of the nix tools.
> 
>             $ export NIXPKGS_ALLOW_BROKEN=1
> 
>         Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
>         (Flake) command, `--impure` must be passed in order to read this
>         environment variable.
> 
>        b) For `nixos-rebuild` you can set
>          { nixpkgs.config.allowBroken = true; }
>        in configuration.nix to override this.
> 
>        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
>          { allowBroken = true; }
>        to ~/.config/nixpkgs/config.nix.
> (use '--show-trace' to show detailed location information)
> This is likely because we are currently in the process of updating to GHC-9.0.2: #160733
> 
> @Chobbes are you interested in trying to fix this up?
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because your review was requested.
