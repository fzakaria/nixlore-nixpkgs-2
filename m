From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofer: init at 2.30b
Date: Mon, 18 Jan 2021 11:18:47 +0000
Message-ID: <100171.rc559494297@nixpkgs.nixlore.dev>
In-Reply-To: <100171.rc559489547@nixpkgs.nixlore.dev>
References: <100171@nixpkgs.nixlore.dev> <100171.rc559489547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100171#discussion_r559494297
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gofer/default.nix b/pkgs/development/compilers/gofer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace prelude.h --replace 'malloc.h' 'stdlib.h'
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    # cp $src/standard.prelude $out/lib

May be needed at run time, need to check.
