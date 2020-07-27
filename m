From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: enable tapi support in cctools
Date: Mon, 27 Jul 2020 20:10:25 +0000
Message-ID: <93912.rc461140541@nixpkgs.nixlore.dev>
In-Reply-To: <93912.patch.630f5d30df42@nixpkgs.nixlore.dev>
References: <93912@nixpkgs.nixlore.dev> <93912.patch.630f5d30df42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93912#discussion_r461140541
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libtapi/default.nix b/pkgs/os-specific/darwin/libtapi/default.nix
> @@ -10,7 +10,10 @@ stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [ cmake python3 ];
> -  buildInputs = [ clang_6.cc ];
> +
> +  # ncurses is required here to avoid a reference to bootstrap-tools, which is
> +  # not allowed for the stdenv.
> +  buildInputs = [ ncurses clang_6.cc ];

We should really get this to build with the current compiler if it's enabled by default, bootstrapping multiple versions is a huge pain and llvm 6 is already quite old at this point.
