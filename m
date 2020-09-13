From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Sun, 13 Sep 2020 17:46:37 +0000
Message-ID: <97768.rc487557170@nixpkgs.nixlore.dev>
In-Reply-To: <97768.rc487553195@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev> <97768.rc487553195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#discussion_r487557170
X-GitHub-Login: freezeboy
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

it looks like it is the LDFLAGS/CFLAGS changes you proposed
