From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Thu, 22 Dec 2022 16:28:03 +0000
Message-ID: <207187.rc1055635119@nixpkgs.nixlore.dev>
In-Reply-To: <207187.rc1055628282@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev> <207187.rc1055628282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#discussion_r1055635119
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -29,6 +43,17 @@ with lib;
>        '';
>      };
>  
> +    _module.assertAndWarn = mkOption {

Quoting [you](https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-736023881):

> The main insight I had was that _module doesn't have a _ at the start because it's for module-internal things, but rather to avoid clashing with option names. While @roberth pointed out that we don't have a checks option at the root, these options are added to submodules as well. So introducing sugar for this could cause problems for any module or submodule which has a checks option. While there is no such option in nixpkgs, we can't be sure that users don't have one on their own.

This is module-internal in spirit anyway.
