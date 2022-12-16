From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Fri, 16 Dec 2022 13:19:29 +0000
Message-ID: <200756.rc1050753490@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655067@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1050753490
X-GitHub-Login: infinisil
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

I think it can make sense to provide both a stable and an unstable version if there is a demand for both. In this case the latest stable version is already ~7 months old, but it is a stable release. Master is of course recent with a presumably a lot of improvements but not yet stable. I don't know janusgraph/hugegraph enough to know how many users there are and whether there's users for both versions though.

Alternatively though, what if we just package the new 1.0.0-rc1 release candidate released [just last week](https://github.com/JanusGraph/janusgraph/releases/tag/v1.0.0-rc1)? I also expect the full release to be soon
