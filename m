From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Tue, 11 Oct 2022 22:16:47 +0000
Message-ID: <192548.rc992821674@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r992821674
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -23,27 +25,28 @@ let
> [...]
> -    "sophus-*"
> -    "tomlib-*"
> +    "io" # used by atlasrep to fetch data from online sources
> +    "irredsol"
> +    "laguna"
> +    "polenta"
> +    "polycyclic"
> +    "resclasses"

the above list of packages is directly taken from an internal source file in GAP. This does not take into account that the list is not closed under taking dependencies: I think at least the `utils` package is missing, possibly more.
