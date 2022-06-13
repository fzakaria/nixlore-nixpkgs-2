From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Mon, 13 Jun 2022 04:58:53 +0000
Message-ID: <158793.rc895327433@nixpkgs.nixlore.dev>
In-Reply-To: <158793.r1003781726@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.r1003781726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r895327433
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,66 @@
> [...]
> +      configuration = mkOption {
> +        type = types.attrsOf (types.submodule ({ config, options, ... }: {
> +          options = {
> +            text = mkOption {
> +              type = types.lines;
> +              default = null;
> +            };
> +          };

Any reason this isn't enough?

```suggestion
        type = types.attrsOf (types.lines);
```

(requires a change in `config.environment.etc` too)
