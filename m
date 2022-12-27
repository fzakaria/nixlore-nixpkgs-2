From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Tue, 27 Dec 2022 20:16:58 +0000
Message-ID: <205636.rc1057894327@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1057894327
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,163 @@
> [...]
> +        default = "hooks";
> +        example = "protocol://yourserver:port/PREFIX/:hook-id";
> +        description = mdDoc ''
> +          The URL path prefix to use for served hooks.
> +        '';
> +      };
> +      hooks = mkOption {
> +        type = types.str;

I'm thinking this option's type should probably be JSON instead of an opaque string, or maybe something even more specific like

```nix
let hooksFormat = pkgs.formats.json {}; in
types.attrsOf (types.submodule ({ name, ... }: {
  freeformType = hooksFormat.type;
  options = {
    id = {
      type = types.str;
      default = name;
    };
    execute-command = {
      type = types.str;
    };
  };
}))
```

...and then use `hooksFormat.generate "webhook-config.json" (builtins.attrValues cfg.hooks)` or something like that. This makes it easier to define hooks across multiple modules, and we can also add an assertion checking that at least one hook is defined.

See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md for more information.

I think this should be done in this PR so that we get the interface right the first time and don't have to do painful migrations in the future. Don't hesitate to ask if you need help implementing this.

One thing to ponder is how this interacts with [`-template`](https://github.com/adnanh/webhook/blob/master/docs/Templates.md). It seems like in typical usage, the template syntax would be confined inside JSON strings, so there should no problem translating it to Nix syntax. If more flexibility turns out to be needed, we can always add a way to configure a hook using a single string in the future.
