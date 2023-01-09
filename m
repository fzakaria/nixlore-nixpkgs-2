From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Mon, 09 Jan 2023 09:06:38 +0000
Message-ID: <209506.rc1064408621@nixpkgs.nixlore.dev>
In-Reply-To: <209506.rc1064210388@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev> <209506.rc1064210388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#discussion_r1064408621
X-GitHub-Login: Izorkin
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

In this case, by default, the following script will be generated  with an empty action.

```
if [ "$reason" = BOUND -o "$reason" = REBOOT ]; then
  # Restart ntpd. We need to restart it to make sure that it will actually do something:
  # if ntpd cannot resolve the server hostnames in its config file, then it will never do
  # anything ever again ("couldn't resolve ..., giving up on it"), so we silently lose
  # time synchronisation. This also applies to openntpd.



 fi

```
