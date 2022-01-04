From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Tue, 04 Jan 2022 09:16:42 +0000
Message-ID: <153441.rc777928369@nixpkgs.nixlore.dev>
In-Reply-To: <153441.rc777922147@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev> <153441.rc777922147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#discussion_r777928369
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -15,8 +15,17 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ''
>      runHook preBuild
> -
> -    $CC -Wall -std=c99 -O3 -fPIC -ldl -shared \
> +    ${if stdenv.isDarwin then ''

I guess we could do this, if we wanted to start treating x86_64 and aarch64 differently, my hope was for as little custom logic as possible. If we can build arm64e with nixpkgs somehow, we might get away without using the system clang.
