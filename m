From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: support darwin platform
Date: Sat, 14 Nov 2020 23:27:36 +0000
Message-ID: <103748.rc523475839@nixpkgs.nixlore.dev>
In-Reply-To: <103748.patch.a9b077b5dd2d@nixpkgs.nixlore.dev>
References: <103748@nixpkgs.nixlore.dev> <103748.patch.a9b077b5dd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103748#discussion_r523475839
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/4/chicken.nix b/pkgs/development/compilers/chicken/4/chicken.nix
> @@ -21,24 +21,32 @@ stdenv.mkDerivation {
>      sha256 = "0hvckhi5gfny3mlva6d7y9pmx7cbwvq0r7mk11k3sdiik9hlkmdd";
>    };
>  
> -  setupHook = lib.ifEnable (bootstrap-chicken != null) ./setup-hook.sh;
> +  setupHook = lib.optional (bootstrap-chicken != null) ./setup-hook.sh;
>  
> -  buildFlags = [ "PLATFORM=${platform}" "PREFIX=$(out)" "VARDIR=$(out)/var/lib" ];

There is a reference to `$buildFlags` in the call to `make spotless` below, it breaks the build of `chickenPackages_4.chicken`.
