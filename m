From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Fri, 21 May 2021 19:24:50 +0000
Message-ID: <123834.rc637172312@nixpkgs.nixlore.dev>
In-Reply-To: <123834.patch.b1b9e003dcc4@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.patch.b1b9e003dcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r637172312
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -90,11 +102,9 @@ in
> [...]
>          MINIO_REGION = "${cfg.region}";
>          MINIO_BROWSER = "${if cfg.browser then "on" else "off"}";
> -      } // optionalAttrs (cfg.accessKey != "") {
> -        MINIO_ACCESS_KEY = "${cfg.accessKey}";
> -      } // optionalAttrs (cfg.secretKey != "") {
> -        MINIO_SECRET_KEY = "${cfg.secretKey}";
> -      };
> +        MINIO_ROOT_USER = "${cfg.rootUser}";

Are quotes needed here? I don't think they are.
