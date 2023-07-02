From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 10:29:35 +0000
Message-ID: <240982.rc1249416645@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249393693@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249393693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249416645
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +        translation on Linux.
> +
> +        Jool can perform stateless IP/ICMP translation (SIIT) or stateful
> +        NAT64, analogous to the IPv4 NAPT. Refer to the upstream
> +        [documentation](https://nicmx.github.io/Jool/en/intro-xlat.html) for
> +        the supported modes of translation and how to configure them.
> +      '';
> +    };

When we move to instances, we could make `networking.jool.nat64` an attribute set of instances, with individual default-true enable toggles. We could then iterate over these instances to create units and get rid of one layer of enable toggles, that need to be toggled.

The idea for the structure would be something like this:

```nix
{
  networking.jool = {
    enable = true;
    nat64 = {
      access = {
        settings = {};
      };
      guest = {};
      test = {
        enable = false;
      };
    };
  };
