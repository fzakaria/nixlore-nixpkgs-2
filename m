From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Mon, 22 May 2023 15:42:17 +0000
Message-ID: <233386.rc1200693321@nixpkgs.nixlore.dev>
In-Reply-To: <233386.patch.345745b6da96@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev> <233386.patch.345745b6da96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#discussion_r1200693321
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -615,7 +615,10 @@ in {
>            ];
>          };
>        };
> -      syncthing-init = mkIf (cfg.settings != {}) {
> +      syncthing-init = mkIf (
> +        # we filter all the null values out to easier compare the two sets
> +        (lib.filterAttrsRecursive (_: v: v != null) cfg.settings) != { devices = {}; folders = {}; options = {}; }

This might fail, if in the future we'll introduce an inner option inside `settings.options` like the following:

```nix
service.syncthing.settings.options = {
    innerSyncthingOption = {
        # Default options:
        key1 = null;
        key2 = null;
    };
};
```

Ideally, I think we should create an intermediate variable that will hold all the settings, with `{}` values also completely filtered, and also inner attributes such that e.g the following settings will be transformed into simply `null`:

```nix
settings = {
    b = {
        c1 = {
            d = null;
        };
        c2 = {
            d1 = null;
            d2 = null;
        };
    };
};
```

This way, when generating the `syncthing-init.service` script, if we'll read a completely filtered version of `cfg.settings`, we will avoid relying on the API not erroring when JSON values are `null`.
