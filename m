From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Thu, 29 Dec 2022 22:03:54 +0000
Message-ID: <208227.rc1059165851@nixpkgs.nixlore.dev>
In-Reply-To: <208227.patch.e8fba92ebbc0@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.patch.e8fba92ebbc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1059165851
X-GitHub-Login: roberth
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

Off-topic: choice between `attrsOf` and `lazyAttrsOf` should probably be a `formats.json` parameter.
