From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Tue, 27 Feb 2024 08:34:43 +0000
Message-ID: <257234.rc1503834035@nixpkgs.nixlore.dev>
In-Reply-To: <257234.patch.ef100396b24c@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.patch.ef100396b24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1503834035
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -68,9 +68,15 @@ let
> [...]
> -      pkgs.replaceDependency { inherit oldDependency newDependency drv; }
> -    ) baseSystemAssertWarn config.system.replaceRuntimeDependencies;
> +  system = let inherit (config.system.replaceDependencies) replacements cutoffPackages; in
> +    if replacements == [] then
> +      # Avoid IFD if possible, by sidestepping replaceDependencies if no replacements are specified.
> +      baseSystemAssertWarn
> +    else
> +      pkgs.replaceDependencies {

```suggestion
      (pkgs.replaceDependencies.override { replaceDirectDependencies = pkgs.replaceDirectDependencies.override { nix = config.nix.package; }; }) {
```

Otherwise, our system may depend on 2 nix versions.
