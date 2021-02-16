From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Tue, 16 Feb 2021 20:30:52 +0000
Message-ID: <113230.rc577117343@nixpkgs.nixlore.dev>
In-Reply-To: <113230.rc576483328@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.rc576483328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r577117343
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.15.nix b/pkgs/development/compilers/go/1.15.nix
> @@ -11,9 +11,9 @@ let
> [...]
>    inherit (lib) optionals optionalString;
>  
> -  go_bootstrap = callPackage ./bootstrap.nix {
> -    inherit Security;
> -  };
> +  version = "1.15.8";
> +
> +  go_bootstrap = callPackage ./bootstrap.nix { };

Please rebase on master and apply the bootstrap changes to `1.16.nix`.

To change the defaults to `go_1_16` you can cherry-pick (wrong commit) or I can push it to this branch for you.
