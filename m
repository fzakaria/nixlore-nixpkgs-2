From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Mon, 09 Jan 2023 10:32:30 +0000
Message-ID: <209506.rc1064488096@nixpkgs.nixlore.dev>
In-Reply-To: <209506.rc1064210388@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev> <209506.rc1064210388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#discussion_r1064488096
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -77,20 +77,21 @@ let
>        ${cfg.extraConfig}
>      '';
>  
> -  exitHook = pkgs.writeText "dhcpcd.exit-hook"
> -    ''
> +  exitHook = pkgs.writeText "dhcpcd.exit-hook" ''
> +    ${optionalString (config.services.ntp.enable || config.services.openntpd.enable || config.services.chrony.enable) ''

> In this case, by default, the following script will be generated with an empty action.

If you look at /etc you'll see this is very common: there's no effort to generate good-looking files in NixOS. It would be good for manual inspection of a generation, but in general it's too much work for too little value.
