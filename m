From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Sun, 11 Jul 2021 09:21:56 +0000
Message-ID: <129904.rc667450631@nixpkgs.nixlore.dev>
In-Reply-To: <129904.patch.8f68b7c15d17@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.patch.8f68b7c15d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r667450631
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lbzip2/default.nix b/pkgs/tools/compression/lbzip2/default.nix
> @@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoconf automake ];
>  
>    preConfigure = ''
> +    sed -i"" -e 's/AC_PREREQ.*/AC_PREREQ(2.64)/' configure.ac

`substituteInPlace` would be preferred as it prints warnings when the pattern doesn't match
