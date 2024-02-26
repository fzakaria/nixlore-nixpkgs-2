From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Mon, 26 Feb 2024 16:23:12 +0000
Message-ID: <257234.rc1502941103@nixpkgs.nixlore.dev>
In-Reply-To: <257234.patch.ef100396b24c@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.patch.ef100396b24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1502941103
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1345,7 +1345,18 @@ with pkgs;
> [...]
> +
> +  replaceDependency = { drv, oldDependency, newDependency, verbose ? true }: replaceDependencies {
> +    inherit drv verbose;
> +    replacements = [{
> +      inherit oldDependency newDependency;
> +    }];
> +    # When newDependency depends on drv, instead of causing infinite recursion, keep it as is.
> +    cutoffPackages = [ newDependency ];

As mentioned in the other comment, should the `cutoffPackages` in general default to `map (x: x.newDependency) replacements`?
