From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Sat, 10 Apr 2021 16:48:12 +0000
Message-ID: <119049.rc611066893@nixpkgs.nixlore.dev>
In-Reply-To: <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r611066893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -106,4 +115,204 @@ rec {
> [...]
> +        abort "formats.elixirConf: should never happen (_elixirType = ${_elixirType})";
> +
> +      elixirMap = set:
> +        let
> +          toEntry = name: value: "${toElixir name} => ${toElixir value}";
> +          entries = concatStringsSep ", " (mapAttrsToList toEntry set);
> +        in
> +        "%{" + entries + "}";

```suggestion
        "%{${entries}";
```
