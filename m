From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Mon, 12 Jun 2023 09:32:12 +0000
Message-ID: <181347.rc1226368542@nixpkgs.nixlore.dev>
In-Reply-To: <181347.rc959606806@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.rc959606806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r1226368542
X-GitHub-Login: rvolosatovs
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

I agree that's better UX, but I directly matched upstream behavior here https://github.com/intel/SGXDataCenterAttestationPrimitives/blob/68a77a852cd911a44a97733aec870e9bd93a3b86/QuoteGeneration/qcnl/linux/sgx_default_qcnl.conf#L23-L26
