From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Finally obviate overlay!
Date: Fri, 20 Aug 2021 16:47:22 +0000
Message-ID: <134923.rc693084820@nixpkgs.nixlore.dev>
In-Reply-To: <134923.rc692933635@nixpkgs.nixlore.dev>
References: <134923@nixpkgs.nixlore.dev> <134923.rc692933635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134923#discussion_r693084820
X-GitHub-Login: Ericson2314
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

@sternenseemann since that one had the typo, neither is doing anything. Maybe we just would compile glibc properly now? Or maybe no one is testing without musl?
