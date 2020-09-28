From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Mon, 28 Sep 2020 03:24:34 +0000
Message-ID: <98983.rc495670819@nixpkgs.nixlore.dev>
In-Reply-To: <98983.patch.71f908c625e4@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev> <98983.patch.71f908c625e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#discussion_r495670819
X-GitHub-Login: uri-canva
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

Copied these from the bazel derivation, would be good to move it to `buildBazelPackage`, but changing that requires updating all the shas of the derivations that  use it.
