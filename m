From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Sun, 25 Dec 2022 15:02:24 +0000
Message-ID: <161815.rc1056965204@nixpkgs.nixlore.dev>
In-Reply-To: <161815.rc1055561990@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.rc1055561990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1056965204
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -296,54 +242,37 @@ in
> [...]
> -    '')
> -  ];
> -
>    ###### implementation
>  
>    config =
> -    let
> -      wrappedSlurm = pkgs.stdenv.mkDerivation {

I initially thought that setting "SLURM_CONF" globally in the environment would be simpler. However, at second thought it is a bad idea: a user to needs to logout/login before they would see an updated config file. This leads to inconsistencies in the used configs.
I reverted it back to `wrappedSlurm`.
