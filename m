From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2: 1.0.6 -> 1.0.8
Date: Sat, 29 Aug 2020 15:14:16 +0000
Message-ID: <94969.rc479658955@nixpkgs.nixlore.dev>
In-Reply-To: <94969.patch.2b6f9909fb35@nixpkgs.nixlore.dev>
References: <94969@nixpkgs.nixlore.dev> <94969.patch.2b6f9909fb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94969#discussion_r479658955
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -10,37 +9,41 @@
> [...]
> -  ];
> -
> -  postPatch = ''
> -    sed -i -e '/<sys\\stat\.h>/s|\\|/|' bzip2.c
> +  # fix shared library options
> +  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace Makefile-libbz2_so \
> +        --replace "soname" "install_name"

This isn't enough, the install_name should point to the absolute path of the library not just it's basename since darwin doesn't use rpath.
