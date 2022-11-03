From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 03 Nov 2022 15:39:47 +0000
Message-ID: <199363.rc1013075039@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1013067688@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1013067688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1013075039
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -286,6 +286,7 @@ in {
>              log_config = mkOption {
>                type = types.path;
>                default = ./synapse-log_config.yaml;
> +              defaultText = lib.literalExpression "nixos/modules/services/matrix/synapse-log_config.yaml";

The documentation generator already needs to deal with paths for the declaration and definition locations. The logic for this is a bit strewn about. It'd make sense to make the generic doc generation take ownership of that functionality and then reuse that logic by passing it to `toPretty`.
