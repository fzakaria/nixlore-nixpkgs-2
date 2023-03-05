From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Sun, 05 Mar 2023 23:11:53 +0000
Message-ID: <195511.rc1125752841@nixpkgs.nixlore.dev>
In-Reply-To: <195511.patch.eb45cd51087f@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev> <195511.patch.eb45cd51087f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#discussion_r1125752841
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -306,6 +313,21 @@ in
> [...]
> +    system.includeBuildDependencies = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Whether to include the build closure of the whole system in
> +        its runtime closure.  This can be useful for making changes
> +        fully offline, as it results in all sources and patches
> +        required to build the system being included.

```suggestion
        Whether to include the build closure of the whole system in
        its runtime closure.  This can be useful for making changes
        fully offline, as it includes all sources, patches and intermediate
        outputs that are required to build all the derivations.
        All derivations really means all derivations, from the bootstrapping
        tools, to the build tools, to the packages, and all the way up to the
        configuration files of the system.
```
