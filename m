From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fox: 1.7.9 -> 1.7.81, unbreak on aarch64-darwin
Date: Fri, 02 Dec 2022 19:27:11 +0000
Message-ID: <204142.rc1038460861@nixpkgs.nixlore.dev>
In-Reply-To: <204142.patch.22f749ebacd6@nixpkgs.nixlore.dev>
References: <204142@nixpkgs.nixlore.dev> <204142.patch.22f749ebacd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204142#discussion_r1038460861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fox/default.nix b/pkgs/development/libraries/fox/default.nix
> @@ -1,31 +1,32 @@
> [...]
>    };
>  
> -  patches = [ ./clang.patch ];
> -
> -  buildInputs = [ libpng libjpeg libtiff zlib bzip2 libXcursor libXext libXrandr libXft ]
> -    ++ lib.optional stdenv.isDarwin CoreServices;
> +  buildInputs = [ libpng libjpeg libtiff zlib bzip2 libGL libGLU libXcursor libXext libXrandr libXft ]
> +    ++ lib.optional stdenv.isDarwin [ CoreServices ];

```suggestion
    ++ lib.optionals stdenv.isDarwin [ CoreServices ];
```
