From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Wed, 17 Feb 2021 18:05:46 +0000
Message-ID: <101604.rc577829988@nixpkgs.nixlore.dev>
In-Reply-To: <101604.rc577759650@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev> <101604.rc577759650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#discussion_r577829988
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -207,6 +207,14 @@ let
>          '';
>        };
>  
> +      enableFscrypt = mkOption {
> +        default = config.security.pam.enableFscrypt;

Update3: It seems to me like the best approach to implement this would be `default = false` and set ` security.pam.services.$name.enableFscrypt = config.security.pam.enableFscrypt` (the actual implementation would be a bit different) for the relevant services. But I'm not sure how realistic that approach currently is for NixOS.
