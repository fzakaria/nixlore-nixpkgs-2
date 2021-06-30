From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xidlehook: new service
Date: Wed, 30 Jun 2021 16:40:28 +0000
Message-ID: <103857.rc661644208@nixpkgs.nixlore.dev>
In-Reply-To: <103857.patch.1c4bcd47777d@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev> <103857.patch.1c4bcd47777d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857#discussion_r661644208
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,145 @@
> [...]
> +            Socket file for controlling the daemon. The path is relative to the
> +            user's home directory. Set to null to not have one.
> +          '';
> +          type = types.nullOr types.str;
> +        };
> +
> +        timerPkgs = mkOption {
> +          default = with pkgs; [xorg.xrandr gawk i3lock-fancy-rapid];

1. why Gawk?
2. whitespace.
```suggestion
          default = with pkgs; [ xorg.xrandr gawk i3lock-fancy-rapid ];
```
