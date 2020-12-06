From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 06 Dec 2020 10:50:35 +0000
Message-ID: <89775.rc537012183@nixpkgs.nixlore.dev>
In-Reply-To: <89775.rc537000669@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.rc537000669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r537012183
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/cmake.nix b/pkgs/development/mobile/androidenv/cmake.nix
> @@ -2,8 +2,8 @@
>  
>  deployAndroidPackage {
>    inherit package os;
> -  buildInputs = [ autoPatchelfHook ]
> -    ++ lib.optional (os == "linux") [ pkgs.stdenv.glibc pkgs.stdenv.cc.cc ];
> +  nativeBuildInputs = [ autoPatchelfHook ]
> +    ++ buildInputs = lib.optional (os == "linux") [ pkgs.stdenv.glibc pkgs.stdenv.cc.cc pkgs.ncurses5 ];

FWIW this change is based on [my suggested patch here](https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-726798100) which worked fine as far as I could tell. Just seems like the patch got mangled on its way into the PR somehow.
