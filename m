From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Sun, 08 Jan 2023 22:14:06 +0000
Message-ID: <209506.rc1064210388@nixpkgs.nixlore.dev>
In-Reply-To: <209506.patch.1293f046b500@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev> <209506.patch.1293f046b500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#discussion_r1064210388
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

You check these now in multiple places and they have to be kept in sync. This is usually error-prone in the long run.

I would rather have the hook generated unconditionally and this `if` statement executed unconditionally. In the worst case, the `if` statement will be empty, but that's pretty harmless. But it cuts down on possibilities that the whole construct could be wrong in some configuration.

So what I would suggest is:

- drop the `mkIf` for  `environment.etc."dhcpcd.exit-hook"`
- drop the `optionalString` that wraps everything here
- keep the `optionalString config.services.*.enable` to avoid generating pointless warnings in the log.
