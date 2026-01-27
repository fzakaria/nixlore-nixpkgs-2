From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 27 Jan 2026 14:40:44 +0000
Message-ID: <225601.rc2732352107@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2732352107
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,565 @@
> [...]
> +            { "${credential.attributeName}" = path; }
> +          else
> +            throw "Argument is not of type `lib.types.path`";
> +        description = ''
> +          Substitute value of any free-formed option with contents of the provided file.
> +          The file is read at runtime before i2pd service starts, file permissions are ignored.
> +        '';
> +        example = ''

```suggestion
        example = lib.literalExpression ''
```
i might be wrong on this but as far as i know you need to use [literalExpression](https://noogle.dev/f/lib/literalExpression) for complex values that you want to render verbatim as nix code
according to noogle:
> For use in the defaultText and example option attributes. Causes the **given string to be rendered verbatim in the documentation as Nix code.** This is necessary for complex values, e.g. functions, or values that depend on other values or packages.
