From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Fri, 21 Jan 2022 13:41:17 +0000
Message-ID: <154046.rc789666104@nixpkgs.nixlore.dev>
In-Reply-To: <154046.patch.b0dcd7fa3437@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.patch.b0dcd7fa3437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r789666104
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -212,6 +212,14 @@ stdenv.mkDerivation (rec {
> [...]
>      })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +
> +    # Prevent the paths module from emitting symbols that we don't use
> +    # when building with separate outputs.
> +    #
> +    # These cause problems as they're not eliminated by GHC's dead code
> +    # elimination on aarch64-darwin. (see #140774 for details).

Can you make the issue ID a link, so it's clickable?
