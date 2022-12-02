From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Fri, 02 Dec 2022 01:54:20 +0000
Message-ID: <203997.rc1037718654@nixpkgs.nixlore.dev>
In-Reply-To: <203997.patch.daa50b9e94d0@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev> <203997.patch.daa50b9e94d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#discussion_r1037718654
X-GitHub-Login: SuperSandro2000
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

for example here we definitely want to split the comment into an extra line
