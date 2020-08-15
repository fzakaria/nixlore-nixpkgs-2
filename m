From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Sat, 15 Aug 2020 06:09:24 +0000
Message-ID: <95487.rc470943553@nixpkgs.nixlore.dev>
In-Reply-To: <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r470943553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -1,28 +1,31 @@
> [...]
> -buildGoModule {
> +buildGoModule rec {
>    pname = "vend";
> -  version = "unstable-2020-06-04";
>  
> -  patches = [./remove_tidy.patch];
> +  ###
> +  # SCARY WARNING ...

I suppose you want to add something here?
