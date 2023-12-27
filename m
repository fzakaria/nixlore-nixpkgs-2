From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: add missing dependency on 'strings'
Date: Wed, 27 Dec 2023 20:19:45 +0000
Message-ID: <257797.rc1437236828@nixpkgs.nixlore.dev>
In-Reply-To: <257797.patch.9faf5e1eadff@nixpkgs.nixlore.dev>
References: <257797@nixpkgs.nixlore.dev> <257797.patch.9faf5e1eadff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257797#discussion_r1437236828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      for f in lesspipe.sh lesscomplete; do
> -      wrapProgram "$out/bin/$f" --prefix-each PATH : "${lib.makeBinPath [ file gnused procps ]}"
> +      wrapProgram "$out/bin/$f" --prefix-each PATH : "${lib.makeBinPath [ binutils file gnused procps ]}"

This should be binutils-unwrapped because we don't need the wrapper and the extra dependenices.

Also please chime into #254409 which fixes the fundamental problem of missing deps.

Edit: see #277168
