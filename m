From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] MPI related packages: use multiple outputs
Date: Sun, 08 Oct 2023 21:26:26 +0000
Message-ID: <259736.rc1349779279@nixpkgs.nixlore.dev>
In-Reply-To: <259736.rc1349747781@nixpkgs.nixlore.dev>
References: <259736@nixpkgs.nixlore.dev> <259736.rc1349747781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259736#discussion_r1349779279
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -66,13 +68,13 @@ in stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optionals fabricSupport [ "--with-psm2=${lib.getDev libpsm2}" "--with-libfabric=${lib.getDev libfabric}" ]
>      ;
>  
>    enableParallelBuilding = true;
>  
>    postInstall = ''
> -    rm -f $out/lib/*.la
> +    find $out/lib/ -name "*.la" -exec rm -f \{} \;

Hehe, silly me, the rm code worked :-)
