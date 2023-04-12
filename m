From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Wed, 12 Apr 2023 05:08:06 +0000
Message-ID: <211172.rc1163610736@nixpkgs.nixlore.dev>
In-Reply-To: <211172.rc1161311146@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.rc1161311146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1163610736
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -60,17 +60,26 @@ let
> [...]
> +  versions =
> +    lib.foldl lib.attrsets.unionOfDisjoint {}
> +      (lib.pipe
> +        (builtins.readDir ./.) [
> +          (lib.mapAttrsToList (k: _: k))
> +          (lib.lists.filter (k: builtins.match "[0-9]+\\.[0-9]+\\.nix" k != null))
> +          (map (f: callPackage (import (./. + "/${f}")) { inherit common patch-sqlite-exception boehmgc-nix_2_3 patch-monitorfdhup; }))
> +        ]);

In 492f42e50ca9a67642d1134c95e37843c72ea842 I've factored out a generally-useful subroutine to `filesystems.nix` and split up the remaining package-specific code into separate definitions.

As you can see, most of the complexity comes from maintaining different naming conventions for the `x.y.nix` files versus the `nix_x_y` attributes.

If you really want even less complexity, just use the same naming scheme for both.
