From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/argonone: init
Date: Fri, 08 Apr 2022 18:11:15 +0000
Message-ID: <167907.rc846370481@nixpkgs.nixlore.dev>
In-Reply-To: <167907.patch.17fc78ea5879@nixpkgs.nixlore.dev>
References: <167907@nixpkgs.nixlore.dev> <167907.patch.17fc78ea5879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167907#discussion_r846370481
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/argonone.nix b/nixos/modules/services/hardware/argonone.nix
> @@ -0,0 +1,58 @@
> [...]
> +              target = <&i2c1>;
> +              __overlay__ {
> +                status = "okay";
> +              };
> +            };
> +          };
> +        '';
> +      }

It seems that [upstream's dts](https://gitlab.com/DarkElvenAngel/argononed/-/blob/master/src/argonone.dts) are not enough to enable the needed pins (i2c1) under NixOS, thus we could either:
- Add the fragment as `dtsText` to the module here
- Patch upstream's .dtc (compiled to .dtbo) to add the needed fragment
- Instruct the user to import and enable [nixos-hardware's module](https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/i2c.nix#L28)

I initially chose the first one for simplicity, but I wonder what would be the preferred method?
