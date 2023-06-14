From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugs: init at 2.0.17
Date: Wed, 14 Jun 2023 07:59:54 +0000
Message-ID: <237608.rc1229183656@nixpkgs.nixlore.dev>
In-Reply-To: <237608.rc1229172423@nixpkgs.nixlore.dev>
References: <237608@nixpkgs.nixlore.dev> <237608.rc1229172423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237608#discussion_r1229183656
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ugs/default.nix b/pkgs/tools/misc/ugs/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    exec = "ugs";
> +    comment = "A cross-platform G-Code sender for GRBL, Smoothieware, TinyG and G2core.";
> +    desktopName = "Universal-G-Code-Sender";
> +    categories = [ "Game" ];
> +  };
> +
> +in
> +stdenv.mkDerivation rec {

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Once again these are non-blocking comments, if you don't want to implement them it's perfectly fine as well !

It's just that I guess, at some point, we will switch to this pattern in `nixpkgs`.
