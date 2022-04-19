From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmXX-ce: refactor
Date: Tue, 19 Apr 2022 19:46:24 +0000
Message-ID: <169353.rc853429142@nixpkgs.nixlore.dev>
In-Reply-To: <169353.patch.aa2a396048f3@nixpkgs.nixlore.dev>
References: <169353@nixpkgs.nixlore.dev> <169353.patch.aa2a396048f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169353#discussion_r853429142
X-GitHub-Login: ericdallo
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

what's the difference between those 2?
