From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Teapot, a compact, type-safe, 3D spreadsheet
Date: Wed, 24 Nov 2021 15:48:58 +0000
Message-ID: <147213.c978001250@nixpkgs.nixlore.dev>
In-Reply-To: <147213@nixpkgs.nixlore.dev>
References: <147213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147213#issuecomment-978001250
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build this from source, but I'm getting an issue with it. Here is what I did so far, in case someone wants to try it:

```
{ stdenv, lib, fetchurl, cmake, glibc, libtirpc, gnulib }:

stdenv.mkDerivation rec {
  pname = "teapot";
  version = "2.3.0";

  src = fetchurl {
    url = "https://www.syntax-k.de/projekte/teapot/teapot-2.3.0.tar.gz";
    sha256 = "sha256-WA4MtBauP7Pfh7xukuQ79ykp1Htl6itQvAms6jv/C2U=";
  };

  nativeBuildInputs = [
    cmake
    gnulib
  ];

  buildInputs = [
    libtirpc
  ];

  NIX_CFLAGS_COMPILE = [ "-I${libtirpc.dev}/include/tirpc" ];
  NIX_LDFLAGS = [ "-ltirpc" ];
}
```

I am going to try with the deb and see if it works.
