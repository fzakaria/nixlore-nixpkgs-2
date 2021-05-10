From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build on darwin
Date: Mon, 10 May 2021 22:18:23 +0000
Message-ID: <122475.rc629719076@nixpkgs.nixlore.dev>
In-Reply-To: <122475.patch.6543ad4db0cc@nixpkgs.nixlore.dev>
References: <122475@nixpkgs.nixlore.dev> <122475.patch.6543ad4db0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122475#discussion_r629719076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -41,7 +41,10 @@ stdenv.mkDerivation rec {
>        src = ./0001-add-placeholder-for-nm.patch;
>        nm = "${stdenv.cc.targetPrefix}nm";
>      })
> -  ];
> +  ]
> +    # TODO: Remove this when upstream releases the following:
> +    # https://gitlab.freedesktop.org/wayland/wayland/-/merge_requests/96
> +    ++ lib.optional stdenv.isDarwin ./0002-fix-darwin-build.patch;

Please fetchpatch https://gitlab.freedesktop.org/wayland/wayland/-/commit/f452e41264387dee4fd737cbf1af58b34b53941b.patch
