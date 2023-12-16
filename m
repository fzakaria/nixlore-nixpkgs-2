From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: validate and add script dependencies
Date: Sat, 16 Dec 2023 13:32:09 +0000
Message-ID: <254409.rc1428811101@nixpkgs.nixlore.dev>
In-Reply-To: <254409.patch.2e2671126e2e@nixpkgs.nixlore.dev>
References: <254409@nixpkgs.nixlore.dev> <254409.patch.2e2671126e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254409#discussion_r1428811101
X-GitHub-Login: SuperSandro2000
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
> +    substituteInPlace $out/bin/lesspipe.sh --replace 'nodash strings' "nodash ${binutils}/bin/strings"

I think we should use the unwrapped binutils to have less dependencies.
