From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mandb: fix cross compiling
Date: Mon, 21 Nov 2022 14:59:55 +0000
Message-ID: <202077.rc1028149560@nixpkgs.nixlore.dev>
In-Reply-To: <202077.patch.a42f7a08755a@nixpkgs.nixlore.dev>
References: <202077@nixpkgs.nixlore.dev> <202077.patch.a42f7a08755a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202077#discussion_r1028149560
X-GitHub-Login: Artturin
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

at line 52 this is added to environment.systemPackages so there's gonna be issues
