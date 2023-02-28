From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 19:32:11 +0000
Message-ID: <218265.rc1120674128@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119484622@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119484622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1120674128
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

Oh, right. So, I should explain that `gcc` here is what's we override in `extension.nix` based on `versions.toml`
Actually, maybe I should override `stdenv` too? Like so

https://github.com/SomeoneSerge/nixpkgs/blob/cc4f01552c2dca50b452170df2770edb71148555/pkgs/development/compilers/cudatoolkit/extension.nix#L11-L15
