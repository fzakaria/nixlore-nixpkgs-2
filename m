From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Wed, 24 Aug 2022 16:40:55 +0000
Message-ID: <161278.rc954033104@nixpkgs.nixlore.dev>
In-Reply-To: <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r954033104
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  # mksquashfs options
> +, squashfsTools ? pkgs.squashfsTools
> +, squash-compression ? "xz -Xdict-size 100%"
> +, squash-block-size ? "1M"
> +}:
> +
> +let

I guess I should add an assert for the naming of the units (the must be prefixed with the name of the portable service)
```suggestion
let
  assertUnitNames = lib.assertMsg (lib.all (u: lib.hasPrefix name u.name) units) ''
      Unit names must be prefixed with the service name
  '';
```
