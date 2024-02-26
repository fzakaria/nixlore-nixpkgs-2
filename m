From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Mon, 26 Feb 2024 18:59:56 +0000
Message-ID: <257234.rc1503148873@nixpkgs.nixlore.dev>
In-Reply-To: <257234.rc1502941103@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.rc1502941103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1503148873
X-GitHub-Login: alois31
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

What is a disadvantage in the general case is not applicable here, so keeping backwards compatibility has little cost. If we don't want the difference, then I'd rather remove this here because it only handles a very weird edge case that I assume to be mostly irrelevant in practuce.
