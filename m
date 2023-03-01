From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Wed, 01 Mar 2023 15:55:56 +0000
Message-ID: <218265.rc1121961011@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119484622@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119484622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1121961011
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -191,7 +209,7 @@ stdenv.mkDerivation rec {
>    preFixup =
>      let rpath = lib.concatStringsSep ":" [
>        (lib.makeLibraryPath (runtimeDependencies ++ [ "$lib" "$out" "$out/nvvm" ]))
> -      "${stdenv.cc.cc.lib}/lib64"
> +      "${gcc.cc.lib}/lib64"

I kept the ugly name, because "backend for nvcc" seemed like the clearest description...
