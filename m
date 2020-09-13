From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 19:25:07 +0000
Message-ID: <97768.rc487567330@nixpkgs.nixlore.dev>
In-Reply-To: <97768.rc487553195@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev> <97768.rc487553195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#discussion_r487567330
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

Yup we're finding this in parallel re the shared lib - it works if we set `cmakeFlags = [ "-DBUILD_SHARED_LIBS=1" ];` in `pkgs.crc32c`. The annoying thing is it won't build both the static and shared libs at the same time, and I'm not sure we want to take away the static lib from packages that might be happily using it. Just checking how many packages it actually affects...
