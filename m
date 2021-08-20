From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Finally obviate overlay!
Date: Fri, 20 Aug 2021 13:24:55 +0000
Message-ID: <134923.rc692943655@nixpkgs.nixlore.dev>
In-Reply-To: <134923.rc692933635@nixpkgs.nixlore.dev>
References: <134923@nixpkgs.nixlore.dev> <134923.rc692933635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134923#discussion_r692943655
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -108,6 +108,20 @@ rec {
> [...]
> +    ++ [ makeStaticLibraries propagateBuildInputs ]
> +
> +    # Apple does not provide a static version of libSystem or crt0.o
> +    # So we can’t build static binaries without extensive hacks.
> +    ++ lib.optional (!stdenv.hostPlatform.isDarwin) makeStaticBinaries
> +
> +    # Glibc doesn’t come with static runtimes by default.
> +    # ++ lib.optional (stdenv.hostPlatform.libc == "glibc") ((lib.flip overrideInStdenv) [ self.stdenv.glibc.static ])

fwiw `makeStaticBinaries` already has some special casing for this (by adding `glibc.static` to `extraTargetLibraries`)
