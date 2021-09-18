From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ng: fix redis connection
Date: Sat, 18 Sep 2021 18:56:20 +0000
Message-ID: <138438.rc711627471@nixpkgs.nixlore.dev>
In-Reply-To: <138438.rc711612182@nixpkgs.nixlore.dev>
References: <138438@nixpkgs.nixlore.dev> <138438.rc711612182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138438#discussion_r711627471
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -33,6 +33,16 @@ let
> [...]
>          };
>        });
> +
> +      # Incompatible with aioredis 2
> +      aioredis = super.aioredis.overridePythonAttrs (oldAttrs: rec {
> +        version = "1.3.1";
> +        src = super.fetchPypi {
> +          inherit (oldAttrs) pname;

Thanks, fixed and rebased.
