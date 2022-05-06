From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add forSystems
Date: Fri, 06 May 2022 22:34:29 +0000
Message-ID: <171864.rc867251029@nixpkgs.nixlore.dev>
In-Reply-To: <171864.rc867248701@nixpkgs.nixlore.dev>
References: <171864@nixpkgs.nixlore.dev> <171864.rc867248701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171864#discussion_r867251029
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flakes.nix b/lib/flakes.nix
> @@ -19,4 +19,24 @@ rec {
> [...]
> +
> +    Type: forSystems :: [String] -> Flake -> ( String -> AttrSet -> t ) -> AttrSet
> +
> +    Example:
> +      nixpkgs.lib.forSystems
> +        [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]
> +        (builtins.getFlake "github:nixos/nixpkgs")
> +        (system: pkgs: { x = pkgs.hello; }}

Fixed
