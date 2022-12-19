From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.musl64.go: fix build
Date: Mon, 19 Dec 2022 17:12:22 +0000
Message-ID: <202856.rc1052445934@nixpkgs.nixlore.dev>
In-Reply-To: <202856.patch.2ff2dc185192@nixpkgs.nixlore.dev>
References: <202856@nixpkgs.nixlore.dev> <202856.patch.2ff2dc185192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202856#discussion_r1052445934
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
> @@ -141,13 +141,13 @@ stdenv.mkDerivation rec {
> [...]
> +  '' + (if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then ''
>      mv bin/*_*/* bin
>      rmdir bin/*_*
>      ${lib.optionalString (!(GOHOSTARCH == GOARCH && GOOS == GOHOSTOS)) ''
>        rm -rf pkg/${GOHOSTOS}_${GOHOSTARCH} pkg/tool/${GOHOSTOS}_${GOHOSTARCH}
>      ''}
> -  '' else if (stdenv.hostPlatform != stdenv.targetPlatform) then ''
> +  '' else if (stdenv.hostPlatform.system != stdenv.targetPlatform.system) then ''

```suggestion
  '' else if !(stdenv.buildPlatform.canExecute stdenv.targetPlatform) then ''
```
