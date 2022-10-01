From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sat, 01 Oct 2022 10:03:53 +0000
Message-ID: <192671.rc985080398@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r985080398
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,119 @@
> [...]
> +                rule = ".*";
> +                require_pass = cfg.wheelAsRoot.needsPassword;
> +              };
> +              wheel_edit_as_root = wheel_run_as_root // { type = "edit"; };
> +            } else { })
> +            //
> +            cfg.settings
> +          );

I can't make this work with `mkMerge` and `mkIf` for some unknown reason... It just keeps failing for me in `toINI` with:
```
error: value is a string while a set was expected

       at /nix/store/50vbgfbcrhlm2q3m111rn4nmxzw0svjv-source/lib/attrsets.nix:356:39:

          355|   mapAttrsToList = f: attrs:
          356|     map (name: f name attrs.${name}) (attrNames attrs);
             |                                       ^
          357|
(use '--show-trace' to show detailed location information)
```
