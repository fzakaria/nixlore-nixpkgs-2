From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Wed, 07 Sep 2022 12:58:01 +0000
Message-ID: <190105.rc964808871@nixpkgs.nixlore.dev>
In-Reply-To: <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.patch.2576bb2c1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r964808871
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -1,31 +1,93 @@
> [...]
>  
> -  dontBuild = true;
> +  # Flags understood by the Jamfile and imported from the environment:
> +  CROSS_COMPILE = stdenv.cc.targetPrefix;
> +  CCFLAGS =
> +    # Appears to be missing from upstream distribution, but is in fact
> +    # open-source redistributable software.
> +    lib.optionals stdenv.isAarch64 [ "-I${./aarch64/zlib/include}" ];

could we pull this from somewhere instead of keeping it in nixpkgs?
