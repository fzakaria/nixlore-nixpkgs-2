From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor zig
Date: Sat, 08 Jul 2023 00:54:28 +0000
Message-ID: <242153.rc1256687627@nixpkgs.nixlore.dev>
In-Reply-To: <242153.rc1256635587@nixpkgs.nixlore.dev>
References: <242153@nixpkgs.nixlore.dev> <242153.rc1256635587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242153#discussion_r1256687627
X-GitHub-Login: AndersonTorres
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

Well, if I am undertstanding your point, the Zig compiler writes and reads cache files, even as part of its own bootstrapping.

Given this, the options I can envise are
- disabling cache (via env vars or cmdline params)
- setting cache directory (via env vars or cmdline params)

If I understood the code, `ZIG_GLOBAL_CACHE_DIR` is the variable created in order to hold this cache. Therefore, in a first sight, I would use something like

```nix
env.ZIG_GLOBAL_CACHE_DIR = "$NIX_BUILD_TOP/zig-cache";
```

or something similar.
However I do not remember if this is allowed.
