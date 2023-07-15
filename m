From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: fix cross-compilation
Date: Sat, 15 Jul 2023 21:40:28 +0000
Message-ID: <241958.rc1264563981@nixpkgs.nixlore.dev>
In-Reply-To: <241958.patch.75e1ccf9073b@nixpkgs.nixlore.dev>
References: <241958@nixpkgs.nixlore.dev> <241958.patch.75e1ccf9073b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241958#discussion_r1264563981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -73,6 +72,9 @@ let
>        ]))
>        swig
>        which # for scripts/dtc-version.sh
> +      ncurses # tools/kwboot
> +      libuuid # tools/mkeficapsule
> +      gnutls # tools/mkeficapsule

It would probably be even more interesting which tools from those are used. We don't use anything like gnutls-config by chance? I don't think that would be cross friendly necessarily.
