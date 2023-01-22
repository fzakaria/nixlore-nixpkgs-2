From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 22 Jan 2023 20:18:11 +0000
Message-ID: <211172.rc1083537798@nixpkgs.nixlore.dev>
In-Reply-To: <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1083537798
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -46,72 +46,44 @@ let
> [...]
> +      # import the filtered files and invoke callPackage on them
> +      (map (filename: callPackage (import (./. + "/${filename}")) {
> +        inherit common patch-sqlite-exception boehmgc-nix_2_3;
> +      }))
> +
> +      # merge the results, raising an error if there are duplicates
> +      (lib.foldl lib.attrsets.unionOfDisjoint {})
>      ];

Minor cleanup/commenting.
