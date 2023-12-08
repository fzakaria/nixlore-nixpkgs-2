From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Fri, 08 Dec 2023 00:07:46 +0000
Message-ID: <257100.rc1419785454@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1419785454
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -53,7 +52,10 @@
>        # attribute it displays `omitted` instead of evaluating all packages,
>        # which keeps `nix flake show` on Nixpkgs reasonably fast, though less
>        # information rich.
> -      legacyPackages = forAllSystems (system: import ./. { inherit system; });
> +      legacyPackages = forAllSystems (system: import ./. {
> +        inherit system;
> +        overlays = [ self.overlays.setLibVersionInfo ];
> +      });

I believe this is not entirely backwards compatible, because if you use `--impure`, `overlays` defaults to stuff from `~/.config/nixpkgs`, whereas passing the argument directly will prevent that from happening. So instead we should just extend it with the overlay:
```suggestion
      legacyPackages = forAllSystems (system:
        (import ./. { inherit system; }).extend self.overlays.setLibVersionInfo
      );
```
