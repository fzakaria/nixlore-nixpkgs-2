From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Tue, 29 Dec 2020 13:11:13 +0000
Message-ID: <106857.rc549699153@nixpkgs.nixlore.dev>
In-Reply-To: <106857.rc549372378@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev> <106857.rc549372378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#discussion_r549699153
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -222,10 +231,14 @@ let
> [...]
> -        # AccountDir dir will be created by tmpfiles to ensure correct permissions
> -        # And to avoid deletion during systemctl clean
> -        # acme/.lego/${cert} is listed so that it is deleted during systemctl clean
> -        StateDirectory = "acme/${cert} acme/.lego/${cert} acme/.lego/${cert}/${certDir}";
> +        # Keep in mind that these directories will be deleted if the user runs
> +        # systemctl clean --what=state
> +        # acme/.lego/${cert} is listed for this reason.
> +        StateDirectory =

This has the effect of changing the generated entries in the unit config from a single line of space separated values to multiple lines for each value. The resulting behaviour is the same, so I changed it anyway in favour of the Nix syntax improvement.
