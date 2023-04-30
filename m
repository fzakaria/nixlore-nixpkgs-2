From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stargazer: fix route ordering
Date: Sun, 30 Apr 2023 01:04:43 +0000
Message-ID: <228817.rc1181147635@nixpkgs.nixlore.dev>
In-Reply-To: <228817.rc1181104798@nixpkgs.nixlore.dev>
References: <228817@nixpkgs.nixlore.dev> <228817.rc1181104798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228817#discussion_r1181147635
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/stargazer.nix b/nixos/modules/services/web-servers/stargazer.nix
> @@ -21,143 +20,174 @@ let
> [...]
> -      description = lib.mdDoc ''
> +      description = mdDoc ''
>          Set to false to disable automatic certificate generation.
>          Use if you want to provide your own certs.
>        '';
>      };
>  
> -    regenCerts = lib.mkOption {

Done. I've broken it out into 2 commits and remove `with lib;`.
