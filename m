From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Tue, 20 Oct 2020 16:02:27 +0000
Message-ID: <98043.rc508649540@nixpkgs.nixlore.dev>
In-Reply-To: <98043.patch.20f6afdc84cb@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev> <98043.patch.20f6afdc84cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#discussion_r508649540
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,9 +1,210 @@
> [...]
> +  };
> +  prePatch = ''
> +    export PATH=$PATH:${cmake}/bin
> +    mkdir deps/srccache
> +    cp "${dsfmt}" "./deps/srccache/dsfmt-${dsfmtVersion}.tar.gz"
> +    cp "${rmath-julia}" "./deps/srccache/Rmath-julia-${rmathVersion}.tar.gz"
> +    cp "${libuv}" "./deps/srccache/libuv-${libuvVersion}.tar.gz"
> +    cp "${virtualenv}" "./deps/srccache/virtualenv-${virtualenvVersion}.tar.gz"

Why do we need virtualenv? I can't think of any good reason. In the past it was used in the build system I think but that is long ago.
