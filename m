From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: use SRI hash format, reformat the package, minor buildInputs changes
Date: Mon, 13 Jun 2022 01:50:19 +0000
Message-ID: <177349.rc895270823@nixpkgs.nixlore.dev>
In-Reply-To: <177349.patch.312928f0bc5d@nixpkgs.nixlore.dev>
References: <177349@nixpkgs.nixlore.dev> <177349.patch.312928f0bc5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177349#discussion_r895270823
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -75,80 +84,89 @@ stdenv.mkDerivation (rec {
> [...]
>    # (http://article.gmane.org/gmane.comp.gnu.core-utils.bugs/19025),
>    # Darwin (http://article.gmane.org/gmane.comp.gnu.core-utils.bugs/19351),
>    # and {Open,Free}BSD.
>    # With non-standard storeDir: https://github.com/NixOS/nix/issues/512
>    # On aarch64+musl, test-init.sh fails due to a segfault in diff.
> -  doCheck = stdenv.hostPlatform == stdenv.buildPlatform
> +  doCheck = isCross
>      && (stdenv.hostPlatform.libc == "glibc" || stdenv.hostPlatform.isMusl)

@dasJ about this line: is there any difference between `stdenv.hostPlatform.isMusl` and `stdenv.hostPlatform.libc == "musl"`?
