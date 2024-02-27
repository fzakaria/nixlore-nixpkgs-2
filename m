From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Tue, 27 Feb 2024 17:45:15 +0000
Message-ID: <257234.rc1504697407@nixpkgs.nixlore.dev>
In-Reply-To: <257234.rc1503835378@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.rc1503835378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1504697407
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1345,7 +1345,18 @@ with pkgs;
> [...]
> +    replacements = [{
> +      inherit oldDependency newDependency;
> +    }];
> +    # When newDependency depends on drv, instead of causing infinite recursion, keep it as is.
> +    cutoffPackages = [ newDependency ];
> +  };
> +
> +  replaceDirectDependencies = callPackage ../build-support/replace-direct-dependencies.nix { };

That's basically the way it was before, see also the sixth commit. Reasons are both that `replaceDirectDependencies` can be useful on its own for some quick hacks without needing IFD, and that it can easily be swapped out with a different implementation. I have made use of both in the past (currently only the latter).
