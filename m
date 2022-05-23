From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-tidy: fix cross-compilation
Date: Mon, 23 May 2022 16:23:25 +0000
Message-ID: <173736.rc879654055@nixpkgs.nixlore.dev>
In-Reply-To: <173736.patch.710918b8fe20@nixpkgs.nixlore.dev>
References: <173736@nixpkgs.nixlore.dev> <173736.patch.710918b8fe20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173736#discussion_r879654055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/html-tidy/default.nix b/pkgs/tools/text/html-tidy/default.nix
> @@ -11,9 +11,18 @@ stdenv.mkDerivation rec {
> [...]
> +  # https://github.com/htacg/tidy-html5/pull/1036
> +  patches = (fetchpatch {
> +    url = "https://github.com/htacg/tidy-html5/commit/e9aa038bd06bd8197a0dc049380bc2945ff55b29.diff";
> +    sha256 = "sha256-Q2GjinNBWLL+HXUtslzDJ7CJSTflckbjweiSMCnIVwg=";
> +  });
>  
> -  cmakeFlags = [];
> +  nativeBuildInputs = [ cmake libxslt/*manpage*/ ]

We are missing manpage here?
