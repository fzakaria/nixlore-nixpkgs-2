From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 24 Jul 2021 12:14:41 +0000
Message-ID: <130441.rc675992097@nixpkgs.nixlore.dev>
In-Reply-To: <130441.rc674822972@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.rc674822972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r675992097
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -215,6 +238,50 @@ let
> [...]
> +        integer-simple = {};
> +      };
> +
> +      # Get some cache going for MUSL-enabled GHC.
> +      pkgsMusl.haskellPackages =
> +        removePlatforms
> +          [
> +            "aarch64-linux" # aarch64 does not appear to be supported

Fixed this up in 95cd2f7a1f7cedaf4fe.
