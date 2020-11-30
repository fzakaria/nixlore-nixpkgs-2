From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: make Postfix support optional (provided you configure the MTA yourself)
Date: Mon, 30 Nov 2020 07:41:45 +0000
Message-ID: <105397.rc532396344@nixpkgs.nixlore.dev>
In-Reply-To: <105397.patch.ad023b0c886f@nixpkgs.nixlore.dev>
References: <105397@nixpkgs.nixlore.dev> <105397.patch.ad023b0c886f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105397#discussion_r532396344
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -38,11 +38,11 @@ let
>    webSettingsJSON = pkgs.writeText "settings.json" (builtins.toJSON webSettings);
>  
>    # TODO: Should this be RFC42-ised so that users can set additional options without modifying the module?
> -  mtaConfig = pkgs.writeText "mailman-postfix.cfg" ''
> +  mtaConfig = if cfg.enablePostfix then pkgs.writeText "mailman-postfix.cfg" ''

This doesn't need to be conditional, since it will only be used if enablePostfix is set anyway. Maybe rename it to `postfixMtaConfig` for clarity?
