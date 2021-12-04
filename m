From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/acme: Features and bug fixes
Date: Sat, 04 Dec 2021 19:05:29 +0000
Message-ID: <147784.rc762456074@nixpkgs.nixlore.dev>
In-Reply-To: <147784.rc757969861@nixpkgs.nixlore.dev>
References: <147784@nixpkgs.nixlore.dev> <147784.rc757969861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147784#discussion_r762456074
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -418,29 +420,29 @@ let
> [...]
> -        default = "_mkRemovedOptionModule";
> +  # These options can be specified within
> +  # security.acme or security.acme.certs.<name>
> +  inheritableOpts =
> +    { inheritDefaults ? false, defaults ? null }: {
> +      validMinDays = mkOption {
> +        type = types.int;
> +        default = if inheritDefaults then defaults.validMinDays else 30;

Done now. The format is `"Inherit from security.acme.defaults, otherwise ${val}"`
