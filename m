From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.musl64.go: fix build
Date: Mon, 03 Apr 2023 15:53:02 +0000
Message-ID: <202856.rc1156151412@nixpkgs.nixlore.dev>
In-Reply-To: <202856.rc1155399737@nixpkgs.nixlore.dev>
References: <202856@nixpkgs.nixlore.dev> <202856.rc1155399737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202856#discussion_r1156151412
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.20.nix b/pkgs/development/compilers/go/1.20.nix
> @@ -141,13 +141,13 @@ stdenv.mkDerivation rec {
> [...]
>      mv bin/*_*/* bin
>      rmdir bin/*_*
>      ${lib.optionalString (!(GOHOSTARCH == GOARCH && GOOS == GOHOSTOS)) ''
>        rm -rf pkg/${GOHOSTOS}_${GOHOSTARCH} pkg/tool/${GOHOSTOS}_${GOHOSTARCH}
>      ''}
> -  '' else lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''
> +  '' else lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system) ''
>      rm -rf bin/*_*

Thanks for figuring out what the difference is and confirming that it's fine to merge
