From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Sat, 09 Dec 2023 11:02:49 +0000
Message-ID: <257100.rc1421399762@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1419785454@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1419785454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1421399762
X-GitHub-Login: Ma27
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

Nice catch, thanks!
