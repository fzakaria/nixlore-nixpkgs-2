From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: init julia_10-bin and julia_16-bin
Date: Sun, 16 May 2021 09:26:42 +0000
Message-ID: <123188.rc633067484@nixpkgs.nixlore.dev>
In-Reply-To: <123188.patch.8949ae188a04@nixpkgs.nixlore.dev>
References: <123188@nixpkgs.nixlore.dev> <123188.patch.8949ae188a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123188#discussion_r633067484
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0-bin.nix b/pkgs/development/compilers/julia/1.0-bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    cp -r . $out
> +    # Setting `LD_LIBRARY_PATH` resolves `Libdl` failures. Not sure why this is
> +    # only necessary on v1.0.x and a cleaner solution is welcome, but after
> +    # staring at `strace` for a few hours this is as clean as I could make it.

Maybe 1.0 adds `$out/lib` to `RPATH` but links no libraries (using `dlopen` instead), so Nixpkgs automatic patchelf removes it from `RPATH`?
