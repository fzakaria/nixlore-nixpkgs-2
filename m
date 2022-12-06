From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Tue, 06 Dec 2022 20:51:56 +0000
Message-ID: <203997.rc1041446559@nixpkgs.nixlore.dev>
In-Reply-To: <203997.rc1037718654@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev> <203997.rc1037718654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#discussion_r1041446559
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openspades/default.nix b/pkgs/games/openspades/default.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_LINK = "-lopenal";
>  
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
> +    broken = (stdenv.isDarwin && stdenv.isAarch64) || (stdenv.isLinux && stdenv.isAarch64) || (stdenv.isDarwin && stdenv.isx86_64);  # never built on aarch64-linux since first introduction in nixpkgs

I agree
