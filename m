From: "landakram" <landakram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: support darwin platform
Date: Sat, 14 Nov 2020 22:34:32 +0000
Message-ID: <103748.rc523471534@nixpkgs.nixlore.dev>
In-Reply-To: <103748.rc523468737@nixpkgs.nixlore.dev>
References: <103748@nixpkgs.nixlore.dev> <103748.rc523468737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103748#discussion_r523471534
X-GitHub-Login: landakram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/4/chicken.nix b/pkgs/development/compilers/chicken/4/chicken.nix
> @@ -21,24 +21,32 @@ stdenv.mkDerivation {
> [...]
>      makeWrapper
> -  ] ++ (lib.ifEnable (bootstrap-chicken != null) [
> +  ] ++ (lib.optionals (bootstrap-chicken != null) [
>      bootstrap-chicken
>    ]);
>  
> -  preBuild = lib.ifEnable (bootstrap-chicken != null) ''
> +  preBuild = lib.optional (bootstrap-chicken != null) ''

Thanks, still learning my way around `lib` 😄
