From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add forSystems
Date: Fri, 06 May 2022 21:17:14 +0000
Message-ID: <171864.rc867221515@nixpkgs.nixlore.dev>
In-Reply-To: <171864.patch.9fb363623b32@nixpkgs.nixlore.dev>
References: <171864@nixpkgs.nixlore.dev> <171864.patch.9fb363623b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171864#discussion_r867221515
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flakes.nix b/lib/flakes.nix
> @@ -19,4 +19,24 @@ rec {
> [...]
> +    via the 'pkgs' argument.
> +
> +    Type: forSystems :: [String] -> Flake -> ( String -> AttrSet -> t ) -> AttrSet
> +
> +    Example:
> +      nixpkgs.lib.forSystems
> +        [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]
> +        (builtins.getFlake "github:nixos/nixpkgs")

If you have lib, you probably already have nixpkgs.  Why make nixpkgs be passed in again, when this could just be `pkgs.forSystems`?

But also, at that point I'm not sure it's meaningfully more convenient than genAttrs on its own?
