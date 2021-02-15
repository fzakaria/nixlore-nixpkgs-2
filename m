From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Mon, 15 Feb 2021 21:11:03 +0000
Message-ID: <113230.rc576424162@nixpkgs.nixlore.dev>
In-Reply-To: <113230.patch.92620ee09029@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.patch.92620ee09029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576424162
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
> @@ -11,8 +11,16 @@ let
>  
>    inherit (lib) optionals optionalString;
>  
> -  go_bootstrap = callPackage ./bootstrap.nix {
> -    inherit Security;
> +  go_bootstrap = callPackage ./binary.nix {

You changed this to `binary.nix`, the others are `bootstrap.nix`.
