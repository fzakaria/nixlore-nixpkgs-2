From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 21:51:33 +0000
Message-ID: <218265.rc1120829790@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119484622@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119484622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1120829790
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

Good point! I agree that `cudaStdenv` could be slightly misleading. It's a little tricky to name... Maybe `matchingStdenv`? `compatibleStdenv`? Idk I'm happy with whatever you feel is most appropriate
