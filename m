From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 06 Dec 2020 10:21:43 +0000
Message-ID: <102378.rc537007287@nixpkgs.nixlore.dev>
In-Reply-To: <102378.rc532056297@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.rc532056297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r537007287
X-GitHub-Login: doronbehar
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

@freezeboy so do you intend to remove this prePatch ? Even if not, perhaps since it's tests related it'd be best to use `postPatch`, per https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md .
