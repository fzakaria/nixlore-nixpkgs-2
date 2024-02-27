From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Tue, 27 Feb 2024 03:00:04 +0000
Message-ID: <257234.rc1503572239@nixpkgs.nixlore.dev>
In-Reply-To: <257234.patch.8bbea7f83608@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.patch.8bbea7f83608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1503572239
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-dependencies.nix b/pkgs/build-support/replace-dependencies.nix
> @@ -0,0 +1,140 @@
> [...]
> +          done
> +          echo "  ];"
> +      done < graph
> +      echo }) > $out
> +    '').outPath;
> +
> +  targetDerivations = [ drv ]
> +    ++ map ({ newDependency, ... }: newDependency) replacements;

Why do we need to the original `drv` here? It does not look like a "target" derivation, but rather like a "source" derivation...
