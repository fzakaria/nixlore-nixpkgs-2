From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Wed, 11 Oct 2023 02:10:24 +0000
Message-ID: <255547.rc1353838044@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1352839547@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1352839547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1353838044
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -470,90 +578,116 @@ let
>        setLoginUid = mkDefault cfg.startSession;
>        limits = mkDefault config.security.pam.loginLimits;
>  
> +      text = let
> +        ensureUniqueOrder = type: rules:
> +          let
> +            headRules = if rules == [] then [] else [ (head rules) ];
> +            tailRules = if rules == [] then [] else tail rules;

Updated in 077cdcc7e9a9ed406860e97ce3590fba15aed18b.
