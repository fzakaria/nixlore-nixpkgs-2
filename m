From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Mon, 12 Jun 2023 22:10:45 +0000
Message-ID: <236295.rc1227292132@nixpkgs.nixlore.dev>
In-Reply-To: <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1227292132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -70,6 +92,10 @@ in
>  
>    config =
>      lib.mkIf cfg.enable {
> +      warnings = lib.optional (cfg.settings.federation.enabled) ''
> +        This option was removed in 0.17.0 and no longer has any effect.
> +      '';

Why not use `mkRemovedOptionModule`?
