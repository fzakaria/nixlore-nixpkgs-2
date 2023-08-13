From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leafnode: 20121101 -> 20140727; leafnode1: init at 1.12
Date: Sun, 13 Aug 2023 03:20:33 +0000
Message-ID: <248394.rc1292628802@nixpkgs.nixlore.dev>
In-Reply-To: <248394.r1575606846@nixpkgs.nixlore.dev>
References: <248394@nixpkgs.nixlore.dev> <248394.r1575606846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248394#discussion_r1292628802
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/news/sn/default.nix b/pkgs/servers/news/sn/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = {
> +    homepage = "https://patrik.iki.fi/sn/";
> +    description = "A small news system for small sites";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = [ lib.maintainers.ne9z ];
> +  };
> +}

```suggestion
{ lib
, stdenv
, fetchurl
, ucspi-tcp 
, zlib
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "sn";
  version = "0.3.8";
  
  src = fetchurl {
    url = "https://www.ibiblio.org/pub/Linux/system/news/transport/sn-${finalAttrs.version}.tar.bz2";
    hash = "sha256-jOfHfVh4FJk8on1bvyu4sq0TERmVthE9yRdIRZbb3fA=";
  };

  postPatch = ''
    substituteInPlace Makefile \
      --replace  '/usr/local' '${placeholder "out"}'
  '';

  buildInputs = [ 
    ucspi-tcp
    zlib
  ];
  
  preInstall = ''
    mkdir -p $out/sbin $out/man/man8
  '';

  meta = {
    homepage = "https://patrik.iki.fi/sn/";
    description = "A small news system for small sites";
    license = lib.licenses.gpl2Only;
    maintainers = [ lib.maintainers.ne9z ];
    platforms = lib.platforms.unix;
  };
})
```

And put this in another PR.
