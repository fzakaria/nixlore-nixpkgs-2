From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.7.15 -> 1.8.1
Date: Tue, 10 Oct 2023 13:52:19 +0000
Message-ID: <247540.rc1352565745@nixpkgs.nixlore.dev>
In-Reply-To: <247540.rc1350808926@nixpkgs.nixlore.dev>
References: <247540@nixpkgs.nixlore.dev> <247540.rc1350808926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247540#discussion_r1352565745
X-GitHub-Login: imlonghao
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

Should be a typo, updated.
