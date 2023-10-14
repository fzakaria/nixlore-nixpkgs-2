From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Sat, 14 Oct 2023 15:19:56 +0000
Message-ID: <260902.rc1359435381@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1359435381
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      "http://downloads.sourceforge.net/sourceforge/${pname}/${pname}-${version}.tar.gz";
> +    hash = "sha256-0KVY6DyymlHZ2Wc27zn0tOVeQ6WJrRrsWUoEjKIvgWs=";
> +  };
> +
> +  patches = [ ./Makefile.patch ];
> +
> +  nativeBuildInputs = [ autoconf automake pkg-config ];
> +  buildInputs = [ bash glib ];

`stdenv` [provides][1] `bash` 

```suggestion
  buildInputs = [ glib ];
```

[1]: https://nixos.org/manual/nixpkgs/unstable/#sec-tools-of-stdenv
