From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build on Darwin
Date: Thu, 04 Mar 2021 15:16:38 +0000
Message-ID: <115083.rc587555880@nixpkgs.nixlore.dev>
In-Reply-To: <115083.patch.78f322f2d0e4@nixpkgs.nixlore.dev>
References: <115083@nixpkgs.nixlore.dev> <115083.patch.78f322f2d0e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115083#discussion_r587555880
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -60,17 +60,12 @@ rec {
>        NIX_CFLAGS_COMPILE = "-DMINIMAL=ON";
>      });
>  
> -    moby = buildGoPackage ((optionalAttrs (stdenv.isLinux)) rec {
> +    moby = buildGoPackage ((optionalAttrs (true)) rec {

Looks like you've accidentally modified this line (for testing?)
