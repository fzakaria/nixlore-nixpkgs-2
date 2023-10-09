From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.7.15 -> 1.8.1
Date: Mon, 09 Oct 2023 21:43:21 +0000
Message-ID: <247540.rc1350808926@nixpkgs.nixlore.dev>
In-Reply-To: <247540.patch.4a519fa14268@nixpkgs.nixlore.dev>
References: <247540@nixpkgs.nixlore.dev> <247540.patch.4a519fa14268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247540#discussion_r1350808926
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -62,6 +80,13 @@ in
>  
>    config = mkIf cfg.enable {
>  
> +    warnings = []
> +      ++ optional (cfg.settings != null && cfg.settings.location != null)
> +        "services.borgmatic.settings.`location` is deprecated, please move your options out of sections to the global scope"

why is only `location` in backticks?
