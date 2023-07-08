From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor zig
Date: Sat, 08 Jul 2023 00:58:14 +0000
Message-ID: <242153.rc1256691461@nixpkgs.nixlore.dev>
In-Reply-To: <242153.rc1256635587@nixpkgs.nixlore.dev>
References: <242153@nixpkgs.nixlore.dev> <242153.rc1256635587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242153#discussion_r1256691461
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -62,27 +60,36 @@ stdenv.mkDerivation rec {
>      "-DZIG_TARGET_MCPU=baseline"
>    ];
>  
> +  preBuild = ''
> +    export HOME=$TMPDIR;
> +  '';

I think the code to set `HOME` (or even better would be `XDG_CACHE_HOME`) is fine. My offer is to make an upstream change that simplifies the nix package. However, I do not see any possible improvement. Perhaps it is fine as-is, and it is expected for nix to override the cache directory as part of the package.
