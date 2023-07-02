From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 09:45:34 +0000
Message-ID: <240982.rc1249394392@nixpkgs.nixlore.dev>
In-Reply-To: <240982.patch.1f28c8defc11@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.patch.1f28c8defc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249394392
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +        [documentation](https://nicmx.github.io/Jool/en/intro-xlat.html) for
> +        the supported modes of translation and how to configure them.
> +      '';
> +    };
> +
> +    networking.jool.nat64.enable = lib.mkEnableOption (lib.mdDoc "a NAT64 instance of Jool.");
> +    networking.jool.nat64.config = lib.mkOption {
> +      type = configFormat.type;

```suggestion
      type = types.submodule {
        freeformType = configFormat.type;
        options = {
          # and the options that should have defaults go here
        };
      };
```

This allows propagating the default values into search.nixos.org in a much nicer way. Same request for the siit part.
