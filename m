From: "p3psi-boo" <p3psi-boo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: patchelf replace liblttng-ust.so.0 to so.1
Date: Sat, 18 Sep 2021 02:15:18 +0000
Message-ID: <138299.rc711425312@nixpkgs.nixlore.dev>
In-Reply-To: <138299.rc711224939@nixpkgs.nixlore.dev>
References: <138299@nixpkgs.nixlore.dev> <138299.rc711224939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138299#discussion_r711425312
X-GitHub-Login: p3psi-boo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -47,6 +47,8 @@ stdenv.mkDerivation rec {
>  
>      ls $pslibs
>    '' + lib.optionalString (!stdenv.isDarwin && !stdenv.isAarch64) ''
> +    mkdir -p $out/lib
> +    ln -s ${lttng-ust}/lib/liblttng-ust.so.1 $out/lib/liblttng-ust.so.0

I think this PR can be merged for temporary needs. We can create a new PR after the Powershell upstream fixed the problem.
