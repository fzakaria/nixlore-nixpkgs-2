From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wxGTK30: remove occurrences in all-packages.nix
Date: Fri, 28 Oct 2022 11:43:03 +0000
Message-ID: <198185.rc1007972913@nixpkgs.nixlore.dev>
In-Reply-To: <198185.patch.a166b351107d@nixpkgs.nixlore.dev>
References: <198185@nixpkgs.nixlore.dev> <198185.patch.a166b351107d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198185#discussion_r1007972913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bochs/default.nix b/pkgs/applications/emulators/bochs/default.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # Boolean flags
>    ++ lib.optionals (SDL2 != null) [ "--with-sdl2" ]
>    ++ lib.optionals (ncurses != null) [ "--with-term" ]
> -  ++ lib.optionals (gtk2 != null && wxGTK != null) [ "--with-wx" ];
> +  ++ lib.optionals (gtk3 != null && wxGTK != null) [ "--with-wx" ];

This part is ugly. If you have some time left over it would be nice to cleanup those null overwrites.
