From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 11:05:52 +0000
Message-ID: <208227.rc1061370653@nixpkgs.nixlore.dev>
In-Reply-To: <208227.rc1059165851@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.rc1059165851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1061370653
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,20 +4,18 @@ with lib;
> [...]
> -    in valueType;
> +  jsonValue = with types; recursive (t:
> +    nullOr (oneOf [
> +      bool
> +      int
> +      float
> +      str
> +      (lazyAttrsOf t)

It should probably be done for all formats. I'm going to leave this to another PR.
