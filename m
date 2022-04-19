From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmXX-ce: refactor
Date: Tue, 19 Apr 2022 20:03:16 +0000
Message-ID: <169353.rc853441708@nixpkgs.nixlore.dev>
In-Reply-To: <169353.rc853429142@nixpkgs.nixlore.dev>
References: <169353@nixpkgs.nixlore.dev> <169353.rc853429142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169353#discussion_r853441708
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix b/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix
> @@ -85,7 +85,7 @@ let
>    ] ++ lib.optionals useMusl [
>      (lib.getDev musl)
>      # GraalVM 21.3.0+ expects musl-gcc as <system>-musl-gcc
> -    (writeShellScriptBin "${stdenv.system}-musl-gcc" ''${lib.getDev musl}/bin/musl-gcc "$@"'')
> +    (writeShellScriptBin "${stdenv.hostPlatform.system}-musl-gcc" ''${lib.getDev musl}/bin/musl-gcc "$@"'')

`stdenv.hostPlatform` is the platform where the code is going to run. This is different from the `stdenv.buildPlatform` that is the code where the code is building.

It doesn't make any difference here, because GraalVM doesn't support cross compilation. But `stdenv.system` AFAIK, is deprecated (because it is not clear what is happening).
