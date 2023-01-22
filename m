From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 22 Jan 2023 01:08:13 +0000
Message-ID: <211172.rc1083375483@nixpkgs.nixlore.dev>
In-Reply-To: <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1083375483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -46,67 +46,29 @@ let
> [...]
> +      minor = baseNameOf d;
> +      major = baseNameOf (dirOf d);
> +    in {
> +      name = "nix_${major}_${minor}";
> +      value = callPackage (import d) {
> +        inherit common patch-sqlite-exception boehmgc-nix_2_3;
> +      };
>      };

We trade simplicity here to theoretical reduce the amount of future merge conflicts which is IMO not worth it.
