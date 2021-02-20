From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hol: 10 -> 14
Date: Sat, 20 Feb 2021 11:42:33 +0000
Message-ID: <113724.rc579645446@nixpkgs.nixlore.dev>
In-Reply-To: <113724.rc579592570@nixpkgs.nixlore.dev>
References: <113724@nixpkgs.nixlore.dev> <113724.rc579592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113724#discussion_r579645446
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/hol/default.nix b/pkgs/applications/science/logic/hol/default.nix
> @@ -46,8 +46,8 @@ stdenv.mkDerivation {
>      cd ${holsubdir}
>  
>      substituteInPlace tools/Holmake/Holmake_types.sml \
> -      --replace "\"/bin/mv\"" "\"mv\"" \
> -      --replace "\"/bin/cp\"" "\"cp\""
> +      --replace "\"/bin/" "\"" \

> This could lead that binaries are used which are not available for this package.

Only stuff from coreutils and some binaries from itself. @potan pls check whether binaries work — they launch and examples work, but I don't know, what would use mv and cp within Holmake ^^
