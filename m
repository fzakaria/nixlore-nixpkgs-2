From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Tue, 27 Feb 2024 08:35:48 +0000
Message-ID: <257234.rc1503835378@nixpkgs.nixlore.dev>
In-Reply-To: <257234.patch.ef100396b24c@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.patch.ef100396b24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1503835378
X-GitHub-Login: dasJ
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

Do we even need this as a top-levle attribute or can we move it into a let to keep the all-packages file cleaner?
