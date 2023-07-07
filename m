From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Fri, 07 Jul 2023 22:15:54 +0000
Message-ID: <242098.rc1256551820@nixpkgs.nixlore.dev>
In-Reply-To: <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1256551820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -49,22 +79,30 @@ in
> [...]
> -      ''
> +      mkIf cfg.channel.enable ''
>          if [ -e "$HOME/.nix-defexpr/channels" ]; then
>            export NIX_PATH="$HOME/.nix-defexpr/channels''${NIX_PATH:+:$NIX_PATH}"
>          fi
>        '';
>  
> +    environment.extraSetup = mkIf (! cfg.channel.enable) ''

```suggestion
    environment.extraSetup = mkIf (!cfg.channel.enable) ''
```
I don't know, probably a nit
