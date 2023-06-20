From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Tue, 20 Jun 2023 11:49:16 +0000
Message-ID: <181347.rc1235150378@nixpkgs.nixlore.dev>
In-Reply-To: <181347.rc959606806@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.rc959606806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r1235150378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -18,50 +18,155 @@ let
> [...]
> -            {option}`services.aesmd.settings.proxy`.
> +        };
> +        options.retryTimes = mkOption {
> +          type = with types; nullOr ints.u32;
> +          default = null;
> +          example = 6;
> +          description = mdDoc ''
> +            Maximum retry times for QCNL. When `null` or set to `0`, no retry will be performed.

I don't think we need to mirror the null here. Not defined would be equal to the option having not default and for clarity we can then also set the default to 0 which is equal to null.
