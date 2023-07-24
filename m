From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:44:38 +0000
Message-ID: <244941.rc1272736768@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272679978@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272679978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272736768
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> +      at the correct location.
> +    '')
>    ];
> 
>    options.services.hedgedoc = {
> -    enable = mkEnableOption (lib.mdDoc "the HedgeDoc Markdown Editor");
> +    enable = mkEnableOption (mdDoc "the HedgeDoc Markdown Editor");
> +    package = mkPackageOption pkgs "hedgedoc" { };

Isn't this just equal to `mkPackageOption` nowadays? Based on its comment, it feels like it's supposed to be the other way around, preferring `mkPackageOption` over `mkPackageOptionMD`.

https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/lib/options.nix#L185-L188
