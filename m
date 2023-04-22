From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rvvm: unstable-2023-01-25 -> 0.5
Date: Sat, 22 Apr 2023 02:23:15 +0000
Message-ID: <227533.rc1174257481@nixpkgs.nixlore.dev>
In-Reply-To: <227533.patch.ca37359bf144@nixpkgs.nixlore.dev>
References: <227533@nixpkgs.nixlore.dev> <227533.patch.ca37359bf144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227533#discussion_r1174257481
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rvvm/default.nix b/pkgs/applications/virtualization/rvvm/default.nix
> @@ -1,35 +1,24 @@
> [...]
> -  buildInputs = [ SDL_compat ];
> +  buildInputs = if stdenv.isDarwin then [ SDL_compat ] else [ libX11 libXext ];
>  
> -  makeFlags =
> -    [ "BUILDDIR=out" "BINARY=rvvm" "USE_SDL=1" "GIT_COMMIT=${src.rev}" "all" "lib" ]
> +  buildFlags = [ "all" "lib" ];
> +
> +  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ]

Do not set DESTDIR, see: https://github.com/NixOS/nixpkgs/issues/65718
