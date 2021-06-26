From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:06:59 +0000
Message-ID: <128189.rc659212724@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659203574@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659203574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659212724
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +          The data directory.
> +        '';
> +      };
> +
> +      settings = mkOption {
> +        default = { };
> +        type = types.submodule {
> +          freeformType = with lib.types; attrsOf anything;

[RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) has been promoting this sort of pattern:

```
  format = pkgs.formats.json {};
  configFile = format.generate "foo.json" cfg.settings;
...
  settings = mkOption {
    type = format.type;
...
  };
```

Under the hood it still uses `toJSON`, so there is no *real* difference in implementation here... just convention and standardization. I think it looks nice.
