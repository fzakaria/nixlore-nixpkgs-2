From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-black,openmoji-color: fix hanging builds
Date: Thu, 26 May 2022 20:23:21 +0000
Message-ID: <174795.rc883052907@nixpkgs.nixlore.dev>
In-Reply-To: <174795.patch.6ee6794c8ca4@nixpkgs.nixlore.dev>
References: <174795@nixpkgs.nixlore.dev> <174795.patch.6ee6794c8ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174795#discussion_r883052907
X-GitHub-Login: kevincox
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

Nit: It seems weird to call one the date and one just "pinned". Maybe just call both `-pinned`?
