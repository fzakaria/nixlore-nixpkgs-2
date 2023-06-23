From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move `ruff-lsp` and fix its wrapper
Date: Fri, 23 Jun 2023 23:07:33 +0000
Message-ID: <239476.rc1240489500@nixpkgs.nixlore.dev>
In-Reply-To: <239476.patch.3f7e8aa057ea@nixpkgs.nixlore.dev>
References: <239476@nixpkgs.nixlore.dev> <239476.patch.3f7e8aa057ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239476#discussion_r1240489500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -291,6 +291,7 @@ mapAliases ({
>    ruamel_base = ruamel-base; # added 2021-11-01
>    ruamel_yaml = ruamel-yaml; # added 2021-11-01
>    ruamel_yaml_clib = ruamel-yaml-clib; # added 2021-11-01
> +  ruff-lsp = throw "ruff-lsp was promoted to a top-level attribute"; # added 2023-06-23

```suggestion
  inherit (super.pkgs) ruff-lsp; # added 2023-06-23
```
