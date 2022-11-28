From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ola: build with ftdidmx support
Date: Mon, 28 Nov 2022 00:05:06 +0000
Message-ID: <187703.rc1033035508@nixpkgs.nixlore.dev>
In-Reply-To: <187703.patch.2494ce82be2d@nixpkgs.nixlore.dev>
References: <187703@nixpkgs.nixlore.dev> <187703.patch.2494ce82be2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187703#discussion_r1033035508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ola/default.nix b/pkgs/applications/misc/ola/default.nix
> @@ -26,7 +27,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ autoreconfHook bison flex pkg-config perl ];
> -  buildInputs = [ libuuid cppunit protobuf zlib avahi libmicrohttpd python3 ];
> +  # libftdi1 is required for ola-ftdidmx plugin (support for 'dumb' FTDI devices)
> +  buildInputs = [ libftdi1 libuuid cppunit protobuf zlib avahi libmicrohttpd python3 ];

```suggestion
  buildInputs = [
    # required for ola-ftdidmx plugin (support for 'dumb' FTDI devices)
    libftdi1
    libuuid
    cppunit
    protobuf
    zlib
    avahi
    libmicrohttpd
    python3
  ];
```
