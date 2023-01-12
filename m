From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Thu, 12 Jan 2023 00:29:02 +0000
Message-ID: <209506.rc1067590658@nixpkgs.nixlore.dev>
In-Reply-To: <209506.rc1064210388@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev> <209506.rc1064210388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#discussion_r1067590658
X-GitHub-Login: blitz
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

The last changes bring back the redundant checks. What did I miss?
