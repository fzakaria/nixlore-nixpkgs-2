From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: switch `paths` option type from listOf to attrsOf
Date: Fri, 21 Aug 2020 01:51:30 +0000
Message-ID: <95809.rc474363625@nixpkgs.nixlore.dev>
In-Reply-To: <95809.patch.00f08005af7d@nixpkgs.nixlore.dev>
References: <95809@nixpkgs.nixlore.dev> <95809.patch.00f08005af7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95809#discussion_r474363625
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -65,41 +106,63 @@ in
> [...]
> -          "/var/log/myapp/*.log" = {
> -            user = "myuser";
> -            group = "mygroup";
> -            rotate = "weekly";
> -            keep = 5;
> -          };
> -        };
> +        type = with types; attrsOf (submodule pathOpts);

Changing the type like this is not backwards compatible, though I'm not sure a backwards compatible type is even possible (even with `coercedTo`). Maybe we could remove the `paths` option completely (with `mkRemovedOptionModule`) and make a new option `pathAttrs` (or maybe `settings`) that has this new type. Then users at least get a good error.

Since this is breaking anyways, we could take this opportunity to get rid of `extraConfig` by having a `settings` that allows all options to be set. Something like this:
```nix
{
  pathAttrs = mkOption {
    type = attrsOf (submodule ({ config, ... }: {
      options = {
        enable = ...;
        path = ...;
        priority = ...;
        frequency = ...;
        keep = ...;
        user = ...;
        group = ...;
        settings = mkOption {
          # false values are ignored (for overriding)
          # true makes it use the attribute name like for `compress`
          # str/int for settings that have an argument
          type = attrsOf (oneOf [ bool str int ]);
        };
      };
      config.settings = {
        su = mkIf (config.user != null && config.group != null) "${config.user} ${config.group}";
        ${config.frequency} = true;
        rotate = config.keep;
      };
    }));
  };
}
```

(function for implementing the shown `settings` semantics left as an exercise :P)
