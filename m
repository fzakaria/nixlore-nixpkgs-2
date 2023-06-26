From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Mon, 26 Jun 2023 07:07:30 +0000
Message-ID: <238357.rc1241720715@nixpkgs.nixlore.dev>
In-Reply-To: <238357.rc1240911417@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.rc1240911417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1241720715
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
> @@ -35,12 +40,20 @@ let
> [...]
> +    platforms = platforms.all;
> +  };
>  } ''
> -  mkdir $out
> -  nix-store --dump ${src} | xz -c > "$out/${name}.nar.xz"
> -''
> +  nix-store --dump ${src} | xz -c > $out
> +'')

1f87f1c02a94
