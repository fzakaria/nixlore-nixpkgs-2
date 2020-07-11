From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: check config file syntax at build time
Date: Sat, 11 Jul 2020 18:56:15 +0000
Message-ID: <92929.rc453223928@nixpkgs.nixlore.dev>
In-Reply-To: <92929.rc453221151@nixpkgs.nixlore.dev>
References: <92929@nixpkgs.nixlore.dev> <92929.rc453221151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92929#discussion_r453223928
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -279,6 +290,8 @@ in
>       "/share/postgresql"
>      ];
>  
> +    system.extraDependencies = lib.optional (cfg.checkConfig && pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) configFileCheck;

I copied the semantics of `nix.checkConfig`. 

https://github.com/NixOS/nixpkgs/blob/release-20.03/nixos/modules/services/misc/nix-daemon.nix#L60

I don't find it good ux that this module throws an assertion error *by default* when cross compiling.
