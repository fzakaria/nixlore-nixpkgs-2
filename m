From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sat, 08 Oct 2022 22:43:06 +0000
Message-ID: <192671.rc990704519@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990704519
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,119 @@
> [...]
> +          commands or edit files {command}`please` and {command}`pleaseedit`
> +          respectively.
> +        '';
> +      };
> +    };
> +
> +    settings = mkOption {
> +      type = types.attrs;

If you're going to use the INI formatter, this should use `pkgs.formats.ini`:
```suggestion
      type = (pkgs.formats.ini {}).type;
```
