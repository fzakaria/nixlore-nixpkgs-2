From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: Determine offline whether renewal is due
Date: Mon, 01 Mar 2021 22:43:17 +0000
Message-ID: <114752.rc585103637@nixpkgs.nixlore.dev>
In-Reply-To: <114752.rc585034413@nixpkgs.nixlore.dev>
References: <114752@nixpkgs.nixlore.dev> <114752.rc585034413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114752#discussion_r585103637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -274,6 +274,31 @@ let
> [...]
> +          [[ -n "$expiration_line" ]]
> +
> +          expiration_date="$(date -d "$expiration_line" +%s)"
> +          now="$(date +%s)"
> +          expiration_s=$[expiration_date - now]
> +          expiration_days=$[expiration_s / (3600 * 24)]   # rounds down
> +
> +          [[ 1 = $[expiration_days > ${toString cfg.validMinDays} ] ]]

My head was stuck between `$[ ]`s. I've applied it, thanks!
