From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 03 Nov 2022 15:33:52 +0000
Message-ID: <199363.rc1013067688@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.16bf4f1db010@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.16bf4f1db010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1013067688
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -286,6 +286,7 @@ in {
>              log_config = mkOption {
>                type = types.path;
>                default = ./synapse-log_config.yaml;
> +              defaultText = lib.literalExpression "nixos/modules/services/matrix/synapse-log_config.yaml";

This is to avoid the "manual depends on nixpkgs location" error. I'm not sure what should be done here. Maybe `toPretty` should somehow be made aware of `pkgs.path` so that it can render internal paths independently of where nixpkgs is located? Previously the path would just get copied to the store and rendered as a string, which seems worse.
