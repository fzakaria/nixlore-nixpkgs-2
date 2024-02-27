From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Tue, 27 Feb 2024 17:36:15 +0000
Message-ID: <257234.rc1504686943@nixpkgs.nixlore.dev>
In-Reply-To: <257234.rc1503572239@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.rc1503572239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1504686943
X-GitHub-Login: alois31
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

What I want here (and what the code correctly does) are the (root) derivations that will be needed for building the result, but before the rewrite. This variable was previously called `knownDerivations`, which I think was even worse. I'd be glad if you can come up with an actually good name, because I can't.
