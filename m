From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Sun, 04 Oct 2020 20:40:15 +0000
Message-ID: <98043.rc499286623@nixpkgs.nixlore.dev>
In-Reply-To: <98043.patch.20f6afdc84cb@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev> <98043.patch.20f6afdc84cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#discussion_r499286623
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,9 +1,210 @@
> [...]
> +    for i in backtrace cmdlineargs; do
> +      mv test/$i.jl{,.off}
> +      touch test/$i.jl
> +    done
> +    rm stdlib/Sockets/test/runtests.jl && touch stdlib/Sockets/test/runtests.jl
> +    rm stdlib/Distributed/test/runtests.jl && touch stdlib/Distributed/test/runtests.jl
> +    sed -e 's/Invalid Content-Type:/invalid Content-Type:/g' -i ./stdlib/LibGit2/test/libgit2.jl
> +    sed -e 's/Failed to resolve /failed to resolve /g' -i ./stdlib/LibGit2/test/libgit2.jl

It looks like we're removing a good number of tests here. Why is that necessary? Are these known failures that we have existing issues for? If so it would be good to mention them here.
