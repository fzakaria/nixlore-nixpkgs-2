From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:58:53 +0000
Message-ID: <101127.rc525625553@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.66071448860f@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.66071448860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525625553
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/defaults.nix b/nixos/modules/config/defaults.nix
> @@ -0,0 +1,68 @@
> [...]
> +        users.defaults.editor = pkgs.vim // { editorCommand = "gvim -f"; };
> +        </programlisting>
> +      '';
> +    };
> +
> +    pager = mkOption {
> +      type = types.pagerPackage;
> +      default = pkgs.less;

The previous default used `less -R`:

```
        PAGER = mkDefault "less -R";
```

The current configuration for `pkgs.less` is simply `less`.

Shouldn't the default for `pkgs.less` be `less -R` and your description instead describe how to override it to the `-R`-less version? (Stating as the note above, that this overrides the default value)
