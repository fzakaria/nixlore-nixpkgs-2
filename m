From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-optimise: persist timer
Date: Sun, 21 May 2023 15:26:38 +0000
Message-ID: <232920.rc1199785948@nixpkgs.nixlore.dev>
In-Reply-To: <232920.patch.f2ea5c05c14e@nixpkgs.nixlore.dev>
References: <232920@nixpkgs.nixlore.dev> <232920.patch.f2ea5c05c14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232920#discussion_r1199785948
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
> @@ -43,14 +33,19 @@ in
> [...]
>          serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
> -        startAt = optionals cfg.automatic cfg.dates;
> +        startAt = lib.optionals cfg.automatic cfg.dates;
>        };
>  
> +      timers.nix-optimise.timerConfig = {
> +        Persistent = true;
> +        RandomizedDelaySec = 1800;

Why do you hardcode `RandomizedDelaySec`?

It is also not mentioned in the commit message.
