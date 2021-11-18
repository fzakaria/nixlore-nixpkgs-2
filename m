From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax: fix build on darwin
Date: Thu, 18 Nov 2021 17:08:04 +0000
Message-ID: <146495.rc752451875@nixpkgs.nixlore.dev>
In-Reply-To: <146495.rc752447100@nixpkgs.nixlore.dev>
References: <146495@nixpkgs.nixlore.dev> <146495.rc752447100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146495#discussion_r752451875
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/pax/default.nix b/pkgs/tools/archivers/pax/default.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1p18nxijh323f4i1s2pg7pcr0557xljl5avv8ll5s9nfr34r5j0w";
>    };
>  
> +  nativeBuildInputs = lib.optional stdenv.isDarwin utmp;

Fixed.
