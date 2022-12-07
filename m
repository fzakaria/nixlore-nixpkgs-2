From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Wed, 07 Dec 2022 01:16:29 +0000
Message-ID: <200756.rc1041649487@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655067@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1041649487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/wrapper.nix b/pkgs/servers/nosql/janusgraph/wrapper.nix
> @@ -0,0 +1,53 @@
> [...]
> +, jdk11
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit (janusgraph-unwrapped) pname version;
> +
> +  src = janusgraph-unwrapped;

> But I figured, since an official binary release exists, we might as well use it; if the source build ever breaks, the binary release will keep working.

This is not the distro spirit we want to follow. If we can compile something feasible from  from source then we should do it and don't need to offer a binary variant. We always have the cache backing us up and people can always download the binary from upstream.

We also do not normally differentiate packages between NixOS and none NixOS, packages should behave and be build the same way to keep things unified.
