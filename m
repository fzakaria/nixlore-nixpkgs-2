From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Fri, 05 Nov 2021 16:51:51 +0000
Message-ID: <142602.rc743826874@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.d8df341832eb@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.d8df341832eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r743826874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
> @@ -106,10 +106,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace $perl/bin/grog \
>        --replace $out/lib/groff/grog $perl/lib/groff/grog
>  
> -  '' + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
>      find $perl/ -type f -print0 | xargs --null sed -i 's|${buildPackages.perl}|${perl}|'
>    '';
> -

I would like to see this empty line back.
