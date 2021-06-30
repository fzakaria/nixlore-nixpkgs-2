From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xidlehook: new service
Date: Wed, 30 Jun 2021 16:41:44 +0000
Message-ID: <103857.rc661645129@nixpkgs.nixlore.dev>
In-Reply-To: <103857.patch.1c4bcd47777d@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev> <103857.patch.1c4bcd47777d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857#discussion_r661645129
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,145 @@
> [...]
> +          default = with pkgs; [xorg.xrandr gawk i3lock-fancy-rapid];
> +          description = "Packages added to PATH for the timer commands.";
> +        };
> +
> +        timers = mkOption {
> +          default = let brightnessCmd = tgt:
> +            "xrandr --output $(xrandr | awk '/ connected/{print $1}') --brightness ${toString tgt} ; " +
> +            "echo brightness ${toString tgt}"; in

Manual hammering:

```suggestion
          default = let 
             brightnessCmd = tgt:
               "xrandr --output $(xrandr | awk '/ connected/{print $1}') --brightness ${toString tgt} ; " +
               "echo brightness ${toString tgt}";
          in
```
