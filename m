From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sat, 28 Nov 2020 16:55:19 +0000
Message-ID: <102378.rc532060752@nixpkgs.nixlore.dev>
In-Reply-To: <102378.rc532056297@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.rc532056297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r532060752
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -1,59 +1,85 @@
> [...]
> +  buildInputs = [ bash subversion apr aprutil expat neon openssl ]
> +    ++ lib.optionals stdenv.isLinux [ e2fsprogs ];
>  
>    # There seems to be no way to pass that path to configure.
> -  NIX_CFLAGS_COMPILE="-I${pkgs.aprutil.dev}/include/apr-1";
> +  NIX_CFLAGS_COMPILE="-I${aprutil.dev}/include/apr-1";
> +
> +  prePatch = ''

Not needed anymore in fact, I remove this line
