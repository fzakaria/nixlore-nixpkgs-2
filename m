From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Sat, 08 Jul 2023 17:32:31 +0000
Message-ID: <221318.rc1257316502@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.d2facca5c0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1257316502
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -151,13 +170,40 @@ in {
>  
>        package = mkOption {
>          type = types.package;
> -        default = pkgs.matrix-synapse;
> -        defaultText = literalExpression "pkgs.matrix-synapse";
> +        default = pkgs.matrix-synapse-unwrapped;
> +        defaultText = literalExpression "pkgs.matrix-synapse-unwrapped";

Hmm, it just occurred to me that `package` should probably be made read-only and point to `wrapped` for the following reasons:

* if you want to override, there are overlays: a modifyable `package`-option only makes sense for packages like `systemd` where modifying the package in an overlay would cause a gazillion rebuilds.
* then it's still safe to use `config.services.matrix-synapse.package` and have the exact package that's used in `matrix-synapse.service`. When using workers where you want the same synapse for the worker services that's useful for instance.
