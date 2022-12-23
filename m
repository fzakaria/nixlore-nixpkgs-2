From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Fri, 23 Dec 2022 20:36:24 +0000
Message-ID: <203221.rc1056638992@nixpkgs.nixlore.dev>
In-Reply-To: <203221.r1229393620@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev> <203221.r1229393620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#discussion_r1056638992
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -133,8 +134,17 @@ in {
> [...]
> +        source = "${swayPackage.unwrapped}/bin/sway";
> +        capabilities = "cap_sys_nice+ep";
> +        owner = "root";
> +        group = "root";
> +      };
> +      polkit.enable = true;
> +      pam.services.swaylock = {};
> +    }

```suggestion
    };
```
