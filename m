From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Tue, 20 Dec 2022 14:24:31 +0000
Message-ID: <200756.rc1053372797@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655067@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1053372797
X-GitHub-Login: ners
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

I've removed the `-unstable` versions, as it is now easy enough to override the source for the stable packages. Both packages build from source, but it is possible to override the `-unwrapped` package to point it to a binary release.
