From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Fri, 20 Jan 2023 19:56:19 +0000
Message-ID: <211783.rc1082989678@nixpkgs.nixlore.dev>
In-Reply-To: <211783.patch.51acc6245e59@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev> <211783.patch.51acc6245e59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#discussion_r1082989678
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -439,6 +446,27 @@ else let
> [...]
> +    # If we use derivations directly here, they end up as build-time dependencies.
> +    # This is especially problematic in the case of disallowed*, since the disallowed
> +    # derivations will be built by nix as build-time dependencies, while those
> +    # derivations might take a very long time to build, or might not even build
> +    # successfully on the platform used.
> +    # However, in order to scan for disallowed references in the final output,
> +    # knowing the out path is sufficient, and the out path can be calculated from
> +    # the derivation without needing to build it, saving time and resources.

how does this interact with CA derivations
