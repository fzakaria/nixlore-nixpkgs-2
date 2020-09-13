From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 18:54:19 +0000
Message-ID: <97768.rc487563974@nixpkgs.nixlore.dev>
In-Reply-To: <97768.rc487553195@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev> <97768.rc487553195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#discussion_r487563974
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ pkgs.crc32c  ];
> +  propagatedBuildInputs = [ cffi ];
> +
> +  preConfigure = ''
> +    export LDFLAGS="-L${pkgs.crc32c}/lib"
> +    export CFLAGS="-I${pkgs.crc32c}/include"
> +  '';
> +

Oh _that's_ very interesting - our `pkgs.crc32c` package on linux doesn't produce any dynamic `.so` libs, only static `libcrc32c.a`.

Looks like it's the same on macos, but for some reason `clang` will link in c++ requirements whereas `gcc` won't. (?)
