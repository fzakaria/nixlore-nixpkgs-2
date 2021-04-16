From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped, gcc, gdb: force targetPrefix if cross compiling
Date: Fri, 16 Apr 2021 15:13:41 +0000
Message-ID: <119625.rc614916513@nixpkgs.nixlore.dev>
In-Reply-To: <119625.rc614911058@nixpkgs.nixlore.dev>
References: <119625@nixpkgs.nixlore.dev> <119625.rc614911058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119625#discussion_r614916513
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -126,7 +125,16 @@ stdenv.mkDerivation {
> [...]
> +    "--enable-plugins"
> +  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.targetPlatform) [
> +    # force target prefix if we are cross-compiling since binutils
> +    # doesn't set the prefix if stdenv.hostPlatform.config and
> +    # stdenv.targetPlatform.config are the same which may happen
> +    # even though we are cross compiling (e. g. pkgsCross.musl64).
> +    "--program-prefix=${targetPrefix}"
> +  ];

Done, thank you!
