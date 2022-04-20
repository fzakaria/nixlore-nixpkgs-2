From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Wed, 20 Apr 2022 10:51:21 +0000
Message-ID: <168510.rc853997289@nixpkgs.nixlore.dev>
In-Reply-To: <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r853997289
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd = {
> +      packages = [ pkgs.linux-wifi-hotspot ];

Is this really needed here? Does the package really contain systemd hooks? Usually this shouldn't be needed as you access the package directly by path in line 40. That should be enough.

```suggestion
```
