From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 18:05:04 +0000
Message-ID: <97768.rc487558888@nixpkgs.nixlore.dev>
In-Reply-To: <97768.rc487553195@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev> <97768.rc487553195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#discussion_r487558888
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

That's the hook that actually runs the tests. It's weird because it works fine on macos, fails on linux.

It's the same for me however the `LDFLAGS`/`CFLAGS` are set.
