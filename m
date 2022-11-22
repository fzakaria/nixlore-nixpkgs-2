From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mandb: fix cross compiling
Date: Tue, 22 Nov 2022 19:12:35 +0000
Message-ID: <202077.rc1029730409@nixpkgs.nixlore.dev>
In-Reply-To: <202077.rc1028149560@nixpkgs.nixlore.dev>
References: <202077@nixpkgs.nixlore.dev> <202077.rc1028149560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202077#discussion_r1029730409
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -34,8 +34,8 @@ in
>  
>        package = lib.mkOption {
>          type = lib.types.package;
> -        default = pkgs.man-db;
> -        defaultText = lib.literalExpression "pkgs.man-db";
> +        default = pkgs.buildPackages.man-db;

Ok. adding a new option just for cross for build seems a bit of an overkill. Chances are no one uses it. So I just override mandb in the cross compiling case.
