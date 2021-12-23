From: "Steven0351" <Steven0351@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-racket: init at 2021-12-11
Date: Thu, 23 Dec 2021 20:16:10 +0000
Message-ID: <131833.rc774763552@nixpkgs.nixlore.dev>
In-Reply-To: <131833.rc774762875@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev> <131833.rc774762875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833#discussion_r774763552
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chez-racket/shared.nix b/pkgs/development/compilers/chez-racket/shared.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  postPatch = ''
> +    export ZLIB="$(find ${zlib.out}/lib -type f | sort | head -n1)"
> +    export LZ4="$(find ${lz4.out}/lib -type f | sort | head -n1)"
> +  '';
> +
> +  nativeBuildInputs = lib.optional stdenv.isDarwin darwin.cctools;

I got the hint for this fix from https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-989086581
