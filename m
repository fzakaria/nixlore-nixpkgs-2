From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Thu, 22 Jul 2021 14:00:14 +0000
Message-ID: <130441.rc674822972@nixpkgs.nixlore.dev>
In-Reply-To: <130441.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r674822972
X-GitHub-Login: sternenseemann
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

Doesn't it just time out? I would have guessed it should work.
