From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: enable tapi support in cctools
Date: Tue, 28 Jul 2020 10:28:25 +0000
Message-ID: <93912.rc461480057@nixpkgs.nixlore.dev>
In-Reply-To: <93912.rc461140541@nixpkgs.nixlore.dev>
References: <93912@nixpkgs.nixlore.dev> <93912.rc461140541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93912#discussion_r461480057
X-GitHub-Login: thefloweringash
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

Looking closer, I don't think clang is intended to be an external dependency. I've pushed an update but I'm still waiting for it to test building stdenv locally.
