From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: add more options to NixOS module and expose unwrapped package
Date: Sat, 11 Mar 2023 02:55:50 +0000
Message-ID: <220450.rc1133016472@nixpkgs.nixlore.dev>
In-Reply-To: <220450.patch.1addf91b0b24@nixpkgs.nixlore.dev>
References: <220450@nixpkgs.nixlore.dev> <220450.patch.1addf91b0b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220450#discussion_r1133016472
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -1,23 +1,63 @@
> [...]
> +
> +    configFile = mkOption {
> +      type = with types; nullOr path;
> +      default = null;
> +      example = literalExpression "./your_config.py";
> +      description = lib.mdDoc ''
> +          Path to the qtile configuration file.
> +          If null, $HOME/.config/qtile/config.py will be used.

```suggestion
          If null, $XDG_CONFIG_HOME/qtile/config.py will be used.
```

This is how it's stated in qtile's manual
