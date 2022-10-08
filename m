From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sat, 08 Oct 2022 22:44:50 +0000
Message-ID: <192671.rc990704625@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990704625
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,119 @@
> [...]
> +        };
> +      };
> +
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +
> +      etc."please.ini" = {
> +        text = generators.toINI { }

And then the config file should be generated and used like so:

```suggestion
        source = (pkgs.formats.ini {}).generate "please.ini" cfg.settings;
```

or something like that.

(You could even simplify by adding an `ini` bind in the `let-in` block: `let ini = pkgs.formats.ini {}; in ...`)
