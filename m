From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidsvn: fix the build
Date: Thu, 12 May 2022 09:28:17 +0000
Message-ID: <172540.rc871162725@nixpkgs.nixlore.dev>
In-Reply-To: <172540.rc871158863@nixpkgs.nixlore.dev>
References: <172540@nixpkgs.nixlore.dev> <172540.rc871158863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172540#discussion_r871162725
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rapidsvn/default.nix b/pkgs/applications/version-management/rapidsvn/default.nix
> @@ -18,12 +18,27 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    meta = {
>      description = "Multi-platform GUI front-end for the Subversion revision system";
>      homepage = "http://rapidsvn.tigris.org/";
>      license = lib.licenses.gpl3Plus;
>      maintainers = [ lib.maintainers.viric ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

I can switch to that but I used this `meta.platforms` to be coherent with Subversion

https://github.com/NixOS/nixpkgs/blob/12697a1621da942e4b12f864b3bdd57d9ddcbea0/pkgs/applications/version-management/subversion/default.nix#L111

What's best?
