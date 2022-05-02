From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] define check-meta.nix configs in config.nix
Date: Mon, 02 May 2022 13:53:24 +0000
Message-ID: <171248.rc862865249@nixpkgs.nixlore.dev>
In-Reply-To: <171248.patch.9f05fc666188@nixpkgs.nixlore.dev>
References: <171248@nixpkgs.nixlore.dev> <171248.patch.9f05fc666188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171248#discussion_r862865249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -58,6 +58,20 @@ let
> [...]
> +      # getEnv part is in check-meta.nix
> +      defaultText = literalExpression ''false || builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1"'';
> +      description = let
> +        url = "https://nixos.org/manual/nixpkgs/stable/#sec-allow-unfree";
> +      in ''
> +        Whether to allow unfree packages.
> +
> +        See <link xlink:href="${url}">Installing unfree packages</link> in the NixOS manual.

```suggestion
      description = ''
        Whether to allow unfree packages.

        See <link xlink:href=https://nixos.org/manual/nixpkgs/stable/#sec-allow-unfree>Installing unfree packages</link> in the NixOS manual.
```
