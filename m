From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.musl64.go: fix build
Date: Mon, 03 Apr 2023 00:14:27 +0000
Message-ID: <202856.rc1155399737@nixpkgs.nixlore.dev>
In-Reply-To: <202856.patch.2ff2dc185192@nixpkgs.nixlore.dev>
References: <202856@nixpkgs.nixlore.dev> <202856.patch.2ff2dc185192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202856#discussion_r1155399737
X-GitHub-Login: zowoq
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

Before this change `rm -rf bin/*_*` was included in the `preInstall` only for `x86_64-darwin`.

No idea why it was like that but it wasn't correct and it was a no op anyway as there wasn't anything for it to remove.

I think it's fine to merge this but I'd send it to staging so we aren't causing a pointless rebuild of all `x86_64-darwin` go packages on master.
