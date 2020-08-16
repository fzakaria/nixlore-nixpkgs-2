From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/3dslicer binary
Date: Sun, 16 Aug 2020 02:23:53 +0000
Message-ID: <95514.rc471055315@nixpkgs.nixlore.dev>
In-Reply-To: <95514.patch.b39659fa5802@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev> <95514.patch.b39659fa5802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514#discussion_r471055315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/5.6.x.nix b/pkgs/servers/sql/mysql/5.6.x.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  preConfigure = stdenv.lib.optional stdenv.isDarwin ''
> +    ln -s /bin/ps $TMPDIR/ps
> +    export PATH=$PATH:$TMPDIR
> +  '';
> +
> +  buildInputs = [ cmake bison ncurses openssl readline zlib perl ];

tools that need to execute a build time should go in `nativeBuildInputs`
```suggestion
  nativeBuildInputs = [ cmake ];
  buildInputs = [ bison ncurses openssl readline zlib perl ];
```
