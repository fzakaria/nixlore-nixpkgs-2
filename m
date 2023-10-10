From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: mergeable log configuration
Date: Tue, 10 Oct 2023 09:23:46 +0000
Message-ID: <260008.rc1351990987@nixpkgs.nixlore.dev>
In-Reply-To: <260008.rc1350716790@nixpkgs.nixlore.dev>
References: <260008@nixpkgs.nixlore.dev> <260008.rc1350716790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260008#discussion_r1351990987
X-GitHub-Login: Ma27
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

No. Using option priority (`mkOption { default = defaultLogConfig; }`) means that declaring _anything_ in `services.matrix-synapse.log` _discards_ everything from `default`.

Setting everything with default priority means that you can add additional properties, but you'll need a higher priority (`mkForce`) to override existing declarations.
