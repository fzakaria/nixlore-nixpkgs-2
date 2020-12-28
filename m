From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Mon, 28 Dec 2020 14:44:53 +0000
Message-ID: <106857.rc549372378@nixpkgs.nixlore.dev>
In-Reply-To: <106857.patch.514a0b6d8adf@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev> <106857.patch.514a0b6d8adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#discussion_r549372378
X-GitHub-Login: symphorien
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

(nitpick) I think a list of string would have the same effect.
