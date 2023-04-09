From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 09 Apr 2023 16:36:33 +0000
Message-ID: <211172.rc1161311146@nixpkgs.nixlore.dev>
In-Reply-To: <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1161311146
X-GitHub-Login: SuperSandro2000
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

Also I am not convinced on this change also because it creates more complexity which I think we don't really need or want.
