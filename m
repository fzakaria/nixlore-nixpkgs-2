From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.9.1 -> 0.10.1
Date: Fri, 13 Jan 2023 10:27:59 +0000
Message-ID: <210324.rc1069213664@nixpkgs.nixlore.dev>
In-Reply-To: <210324.rc1068912229@nixpkgs.nixlore.dev>
References: <210324@nixpkgs.nixlore.dev> <210324.rc1068912229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210324#discussion_r1069213664
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -59,16 +38,20 @@ stdenv.mkDerivation rec {
> [...]
> +
>    cmakeFlags = [
>      # file RPATH_CHANGE could not write new RPATH
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
>    ];
>  
>    doCheck = true;
> -  checkPhase = ''

I don't know where `make` puts the stage3 build. It seems to be in zig-cache. But `make install` puts the stage3 build in a consistent place, so I decided to use installCheck.
