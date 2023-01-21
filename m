From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] minimacy: init at 0.6.2
Date: Sat, 21 Jan 2023 20:26:32 +0000
Message-ID: <211400.rc1083331988@nixpkgs.nixlore.dev>
In-Reply-To: <211400.patch.78afd4d4727f@nixpkgs.nixlore.dev>
References: <211400@nixpkgs.nixlore.dev> <211400.patch.78afd4d4727f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211400#discussion_r1083331988
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/minimacy/default.nix b/pkgs/development/compilers/minimacy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildInputs = [ libGL libGLU ] ++ lib.optionals stdenv.isLinux [ alsaLib libX11 libXext ];
> +
> +  enableParallelBuilding = true;
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-unused-result";
> +
> +  buildPhase = ''

add `runHook preBuild` at the beginning, and `runHook postBuild` at the end.
