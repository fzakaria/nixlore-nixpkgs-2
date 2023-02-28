From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 01:31:03 +0000
Message-ID: <218265.rc1119484622@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.0c25f5aa7ffb@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.0c25f5aa7ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119484622
X-GitHub-Login: samuela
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

the gcc/stdenv distinction here is subtle enough i believe it deserves a comment
