From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Thu, 20 Jul 2023 14:11:51 +0000
Message-ID: <228387.rc1269523181@nixpkgs.nixlore.dev>
In-Reply-To: <228387.rc1264222003@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.rc1264222003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1269523181
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -43,34 +41,42 @@ let
> [...]
> -      description = lib.mdDoc ''
> +      description = mdDoc ''
>          Whether users of the `wheel` group must provide a password to
>          run commands as super user via {command}`doas`.
>        '';
>      };
>  
> +    sudoShim = mkOption {

Don't do that, just use nested options. Submodules are mostly useful combined with lists or sets of arbitrary keys, e.g. systemd.services.*. It doesn't add anything here and on top of that submodules also come with performance implications due to the nested context.
