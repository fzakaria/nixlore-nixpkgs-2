From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Sat, 03 Dec 2022 01:06:00 +0000
Message-ID: <200756.rc1038654930@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1038654930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23925,7 +23929,15 @@ with pkgs;
> [...]
> -  janusgraph = callPackage ../servers/nosql/janusgraph { };
> +  janusgraph-unwrapped = callPackage ../servers/nosql/janusgraph { };
> +  janusgraph = callPackage ../servers/nosql/janusgraph/wrapper.nix {
> +    inherit janusgraph-unwrapped;
> +  };
> +
> +  janusgraph-unwrapped_HEAD = callPackage ../servers/nosql/janusgraph/head.nix { };
> +  janusgraph_HEAD = callPackage ../servers/nosql/janusgraph/wrapper.nix {

We do not call such packages HEAD but use -unstable suffix.
