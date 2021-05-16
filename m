From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: init julia_10-bin and julia_16-bin
Date: Sun, 16 May 2021 10:01:28 +0000
Message-ID: <123188.rc633071091@nixpkgs.nixlore.dev>
In-Reply-To: <123188.rc633067484@nixpkgs.nixlore.dev>
References: <123188@nixpkgs.nixlore.dev> <123188.rc633067484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123188#discussion_r633071091
X-GitHub-Login: ghost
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

Thank you, that could be it. Will investigate.
