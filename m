From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fzf: refactor two options
Date: Sat, 03 Dec 2022 18:45:45 +0000
Message-ID: <204316.rc1038819111@nixpkgs.nixlore.dev>
In-Reply-To: <204316.patch.3126eb762147@nixpkgs.nixlore.dev>
References: <204316@nixpkgs.nixlore.dev> <204316.patch.3126eb762147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204316#discussion_r1038819111
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
> @@ -5,18 +5,8 @@ let
> [...]
> -      keybindings = mkOption {
> -        type = types.bool;
> -        description = lib.mdDoc "Whether to set up fzf keybindings";
> -        default = false;
> -        example = true;
> -      };
> +      fuzzyCompletion = mkEnableOption (mdDoc "use fzf for fuzzy completion");
> +      keybindings = mkEnableOption (mdDoc "set up fzf keybindings");

```suggestion
            keybindings = mkEnableOption (mdDoc "fzf keybindings");
```
`mkEnableOption` automatically prepends "Whether to enable"
