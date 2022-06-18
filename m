From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Sat, 18 Jun 2022 19:41:46 +0000
Message-ID: <178180.rc901009271@nixpkgs.nixlore.dev>
In-Reply-To: <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev> <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#discussion_r901009271
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
> @@ -0,0 +1,41 @@
> [...]
> +, lua51Packages
> +, toVimPlugin
> +}:
> +let
> +  # sanitizeDerivationName
> +  normalizeName = name:
> +    (lib.concatMapStrings (s: if lib.isList s then "-" else s))
> +      ((builtins.split "[.]") name);

```suggestion
  normalizeName = lib.replaceStrings [ "." ] [ "-" ];
```
