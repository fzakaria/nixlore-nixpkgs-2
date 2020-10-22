From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Thu, 22 Oct 2020 13:50:10 +0000
Message-ID: <98983.rc510177511@nixpkgs.nixlore.dev>
In-Reply-To: <98983.rc495670819@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev> <98983.rc495670819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#discussion_r510177511
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
> @@ -64,11 +67,19 @@ buildBazelPackage rec {
> [...]
> +    preBuild = stdenv.lib.optionalString stdenv.isDarwin ''
> +        # Framework search paths aren't added by bintools hook
> +      # https://github.com/NixOS/nixpkgs/pull/41914
> +      export NIX_LDFLAGS+=" -F${CoreFoundation}/Library/Frameworks -F${CoreServices}/Library/Frameworks -F${Foundation}/Library/Frameworks"
> +
> +      # libcxx includes aren't added by libcxx hook
> +      # https://github.com/NixOS/nixpkgs/pull/41589
> +      export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem ${libcxx}/include/c++/v1"

there doesn't seem to be that many (a dozen ?) so if you are sure of the fix, it is doable (if you want to :) ).
