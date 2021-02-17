From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microscheme: refactor, fix build on darwin and cross-compilation
Date: Wed, 17 Feb 2021 07:37:14 +0000
Message-ID: <113369.rc577383876@nixpkgs.nixlore.dev>
In-Reply-To: <113369.rc577381305@nixpkgs.nixlore.dev>
References: <113369@nixpkgs.nixlore.dev> <113369.rc577381305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113369#discussion_r577383876
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microscheme/default.nix b/pkgs/development/compilers/microscheme/default.nix
> @@ -1,21 +1,24 @@
> [...]
> -
> -  installPhase = ''
> -    make install PREFIX=$out
> +  postPatch = ''
> +    substituteInPlace makefile --replace gcc ${stdenv.cc.targetPrefix}cc
>    '';
>  
> +  nativeBuildInputs = [ makeWrapper vim ];

Yeah the build script calls `xxd`. Is there a more minimal way to provide this?
