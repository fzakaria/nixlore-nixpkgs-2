From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tboot: 1.9.8 -> 1.10.1
Date: Sat, 24 Apr 2021 12:40:13 +0000
Message-ID: <120486.rc619654392@nixpkgs.nixlore.dev>
In-Reply-To: <120486.rc619648369@nixpkgs.nixlore.dev>
References: <120486@nixpkgs.nixlore.dev> <120486.rc619648369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120486#discussion_r619654392
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tboot/default.nix b/pkgs/tools/security/tboot/default.nix
> @@ -1,27 +1,23 @@
> [...]
>  
>    enableParallelBuilding = true;
>  
> -  hardeningDisable = [ "pic" "stackprotector" ];
> -
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error=address-of-packed-member" ];
> +  preConfigure = ''
> +    substituteInPlace tboot/Makefile --replace /usr/bin/perl ${perl}/bin/perl

https://sourceforge.net/p/tboot/code/ci/v1.10.1/tree/tboot/Makefile#l146

Is there a better way of fixing this?
