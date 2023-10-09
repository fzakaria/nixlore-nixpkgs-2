From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: mergeable log configuration
Date: Mon, 09 Oct 2023 19:18:43 +0000
Message-ID: <260008.rc1350716790@nixpkgs.nixlore.dev>
In-Reply-To: <260008.patch.e5928d9a7367@nixpkgs.nixlore.dev>
References: <260008@nixpkgs.nixlore.dev> <260008.patch.e5928d9a7367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260008#discussion_r1350716790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -394,6 +387,47 @@ in {
> [...]
>  
> +      log = mkOption {
> +        type = types.attrsOf format.type;
> +        defaultText = literalExpression defaultCommonLogConfigText;
> +        description = mdDoc ''
> +          Default configuration for the loggers used by `matrix-synapse` and its workers.
> +          The defaults are added with the default priority which means that
> +          these will be merged with additional declarations. For instance

I am confused a bit because default priority would mean that I wouldn't need to use mkForce.
