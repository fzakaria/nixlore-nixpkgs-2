From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Finally obviate overlay!
Date: Fri, 20 Aug 2021 13:10:31 +0000
Message-ID: <134923.rc692933635@nixpkgs.nixlore.dev>
In-Reply-To: <134923.patch.3edba5edfcee@nixpkgs.nixlore.dev>
References: <134923@nixpkgs.nixlore.dev> <134923.patch.3edba5edfcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134923#discussion_r692933635
X-GitHub-Login: roberth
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

Does this line have a future?

It has been unchanged since its introduction 3 years ago https://github.com/NixOS/nixpkgs/commit/3c36dccd7ca4bcc3a3899e794864780dc7a4ce8c but this move breaks the little context we have. This might be a good time to delete this commented code.
