From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Fri, 21 Jul 2023 23:48:13 +0000
Message-ID: <242098.rc1271171024@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1269891427@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1269891427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1271171024
X-GitHub-Login: emilazy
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

That seems like the behaviour that someone ripping out a formerly-mandatory system component to avoid non-flakes things would want, given that properly flakes-aware tools like `nixos-rebuild(8)` won't look at the Nix path when used correctly.
