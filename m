From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: Add secrets handling
Date: Wed, 29 Sep 2021 11:50:57 +0000
Message-ID: <139466.rc718429624@nixpkgs.nixlore.dev>
In-Reply-To: <139466.patch.0846ade461bf@nixpkgs.nixlore.dev>
References: <139466@nixpkgs.nixlore.dev> <139466.patch.0846ade461bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139466#discussion_r718429624
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -38,6 +42,15 @@ in {
>            For this to work, the <literal>ssh</literal> SSS service must be enabled in the sssd configuration.
>          '';
>        };
> +      environmentFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = ''
> +          File containing environment variables to be passed to the sssd service,

There's a good description format that's shared between a number of `environmentFile` options throughout NixOS:
- [services.hedgedoc.environmentFile](https://search.nixos.org/options?channel=21.05&from=0&size=50&sort=relevance&type=packages&query=services.hedgedoc.environmentFile)
- [services.prometheus.environmentFile](https://search.nixos.org/options?channel=21.05&show=services.prometheus.environmentFile&from=0&size=50&sort=relevance&type=packages&query=services.prometheus.environmentFile)
- [services.murmur.environmentFile](https://search.nixos.org/options?channel=21.05&show=services.murmur.environmentFile&from=0&size=50&sort=relevance&type=packages&query=services.murmur.environmentFile)

I'd advise to use it for this option too.
