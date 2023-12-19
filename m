From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: validate and add script dependencies
Date: Tue, 19 Dec 2023 01:39:02 +0000
Message-ID: <254409.rc1430812471@nixpkgs.nixlore.dev>
In-Reply-To: <254409.rc1428811007@nixpkgs.nixlore.dev>
References: <254409@nixpkgs.nixlore.dev> <254409.rc1428811007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254409#discussion_r1430812471
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -28,9 +46,61 @@ stdenv.mkDerivation rec {
>    installFlags = [ "DESTDIR=$(out)" ];
>  
>    postInstall = ''
> -    for f in lesspipe.sh lesscomplete; do
> -      wrapProgram "$out/bin/$f" --prefix-each PATH : "${lib.makeBinPath [ file gnused procps ]}"
> -    done
> +    # resholve doesn't see strings in an array definition

https://github.com/wofr06/lesspipe/blob/63872f3214606e6e7d11616097cf6e3ffa54fc78/lesspipe.sh#L607 the specific case in context
