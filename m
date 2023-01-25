From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 15:54:09 +0000
Message-ID: <212282.rc1086821250@nixpkgs.nixlore.dev>
In-Reply-To: <212282.rc1086711357@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.rc1086711357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086821250
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -51,6 +51,23 @@ with pkgs;
> [...]
>  
> +  pkg-configPackages =
> +    let
> +      # pkg-configPackages test needs a Nixpkgs with allowUnsupportedPlatform
> +      # in order to filter out the unsupported packages without throwing any errors
> +      # tryEval would be too fragile, masking different problems as if they're
> +      # unsupported platform problems.
> +      allPkgs = import ../top-level {

That risks copying a path to the store. `pkgs.path` is too complicated for me; most imports happen by path expression, which is known to work well.
