From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyp2mat: init at 0.0.17
Date: Thu, 06 Aug 2020 03:53:56 +0000
Message-ID: <94765.rc466130185@nixpkgs.nixlore.dev>
In-Reply-To: <94765.patch.4390d9b9f188@nixpkgs.nixlore.dev>
References: <94765@nixpkgs.nixlore.dev> <94765.patch.4390d9b9f188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94765#discussion_r466130185
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hyp2mat/default.nix b/pkgs/applications/science/electronics/hyp2mat/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libtool
> +    gnumake
> +    bison
> +    flex
> +    gengetopt
> +    help2man
> +    groff
> +  ];

commands that need to be executed at build-time should go in nativeBuildInputs
```suggestion
  nativeBuildInputs = [
      autoreconfHook
      pkgconfig
  ];

  buildInputs = [
    libharu
    libpng
    zlib


    bison
    flex
    gengetopt
    help2man
    groff
  ];
```

gnumake is available by default, and libtool is brought in by `autoreconfhook`
