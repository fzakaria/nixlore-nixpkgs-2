From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Thu, 20 Jul 2023 19:40:16 +0000
Message-ID: <242098.rc1269891427@nixpkgs.nixlore.dev>
In-Reply-To: <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1269891427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -49,22 +79,30 @@ in
> [...]
> +    # it when empty.
>      environment.sessionVariables = {
>        NIX_PATH = cfg.nixPath;
>      };
>  
> -    system.activationScripts.nix-channel = stringAfter [ "etc" "users" ]
> -      ''
> +    nix.settings.nix-path = mkIf (! cfg.channel.enable) (mkDefault "");

I don't think we want to set this to empty string here because that clears the default nix-path setting of nix which breaks many programs like nix-tree or comma which rely on it to find some nixpkgs which in my case points to a flake.
