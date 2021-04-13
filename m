From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 13 Apr 2021 21:53:21 +0000
Message-ID: <117881.rc612800828@nixpkgs.nixlore.dev>
In-Reply-To: <117881.patch.75a93dfecc6c@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.patch.75a93dfecc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612800828
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,211 +1,154 @@
> [...]
> +  # CMake is used to build the vendored dependencies, not Julia itself.
> +  dontUseCmakeConfigure = true;
> +  enableParallelBuilding = true;
>    preBuild = ''
> -    sed -e '/^install:/s@[^ ]*/doc/[^ ]*@@' -i Makefile
> -    sed -e '/[$](DESTDIR)[$](docdir)/d' -i Makefile
> -    export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
> +    makeFlagsArray+=(TAGGED_RELEASE_BANNER="Nix build: https://nixos.org")

Do you think it might make sense to put the julia version/commit hash in here as well? Or is that covered somewhere else?
