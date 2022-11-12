From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fzf: init module
Date: Sat, 12 Nov 2022 22:48:27 +0000
Message-ID: <200752.rc1020815253@nixpkgs.nixlore.dev>
In-Reply-To: <200752.patch.257a832e61e9@nixpkgs.nixlore.dev>
References: <200752@nixpkgs.nixlore.dev> <200752.patch.257a832e61e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200752#discussion_r1020815253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
> @@ -0,0 +1,37 @@
> [...]
> +        description = lib.mdDoc "Whether to set up fzf keybindings";
> +        default = false;
> +        example = true;
> +      };
> +    };
> +  };
> +  config = {
> +    environment.systemPackages = if cfg.keybindings || cfg.fuzzyCompletion then [ pkgs.fzf ] else [];

```suggestion
    environment.systemPackages = lib.optional (cfg.keybindings || cfg.fuzzyCompletion) pkgs.fzf;
```
