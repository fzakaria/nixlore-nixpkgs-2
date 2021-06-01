From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Tue, 01 Jun 2021 02:33:30 +0000
Message-ID: <123834.rc642743654@nixpkgs.nixlore.dev>
In-Reply-To: <123834.rc637171298@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.rc637171298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r642743654
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -69,6 +70,17 @@ in
>        type = types.package;
>        description = "Minio package to use.";
>      };
> +
> +    extraConfig = mkOption {
> +        type = types.attrsOf types.str;
> +        default = {};
> +        example = { MINIO_ROOT_USER = "minio"; };

Some people are a fan of adding these options. I think it adds value if its going to be very common, but otherwise it just adds noise. But my opinion isn't all that important, so you should go with what you think. I just thought I'd raise the point for discussion.
