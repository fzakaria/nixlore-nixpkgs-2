From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mandb: fix cross compiling
Date: Sun, 18 Dec 2022 19:45:39 +0000
Message-ID: <202077.rc1051655251@nixpkgs.nixlore.dev>
In-Reply-To: <202077.rc1051599326@nixpkgs.nixlore.dev>
References: <202077@nixpkgs.nixlore.dev> <202077.rc1051599326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202077#discussion_r1051655251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -52,9 +52,13 @@ in
>      environment.systemPackages = [ cfg.package ];
>      environment.etc."man_db.conf".text =
>        let
> +        mandbForBuild = if pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform then

Does this need callPackage though?
