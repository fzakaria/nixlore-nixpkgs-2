From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-black,openmoji-color: fix hanging builds
Date: Thu, 26 May 2022 20:33:49 +0000
Message-ID: <174795.rc883060617@nixpkgs.nixlore.dev>
In-Reply-To: <174795.rc883052907@nixpkgs.nixlore.dev>
References: <174795@nixpkgs.nixlore.dev> <174795.rc883052907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174795#discussion_r883060617
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -14,6 +17,34 @@ let
> [...]
> +      (fetchpatch {
> +        url = "https://github.com/fontforge/fontforge/commit/69e263b2aff29ad22f97f13935cfa97a1eabf207.patch";
> +        sha256 = "06yyf90605aq6ppfiz83mqkdmnaq5418axp9jgsjyjq78b00xb29";
> +      })
> +    ];
> +    buildInputs = old.buildInputs ++ [ libuninameslist ];
> +  });
> +  scfbuild-with-pinned-fontforge = scfbuild.override (old: {

I prefer using the version then. Fixed.
