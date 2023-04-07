From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minipro: init
Date: Fri, 07 Apr 2023 15:38:56 +0000
Message-ID: <223447.rc1160785865@nixpkgs.nixlore.dev>
In-Reply-To: <223447.patch.cc46277bf587@nixpkgs.nixlore.dev>
References: <223447@nixpkgs.nixlore.dev> <223447.patch.cc46277bf587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223447#discussion_r1160785865
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/minipro.nix b/nixos/modules/programs/minipro.nix
> @@ -0,0 +1,32 @@
> [...]
> +      };
> +
> +      package = mkOption {
> +        default = pkgs.minipro;
> +        defaultText = literalExpression "pkgs.minipro";
> +        description = mdDoc "Minipro package to use.";
> +        type = types.package;
> +      };

So I learned about `mkPackageOptionMD` a few days ago. Maybe this could use that?

```suggestion
      package = mkPackageOptionMD pkgs "minipro" { };
```

I was coming back to this PR to merge, but it looks like there's a merge conflict in the release notes now too (meant to come back to this earlier, oops)
