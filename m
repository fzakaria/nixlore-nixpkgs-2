From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianoteq.standard-8: init at 8.1.1
Date: Mon, 17 Jul 2023 15:55:55 +0000
Message-ID: <243116.rc1265576484@nixpkgs.nixlore.dev>
In-Reply-To: <243116.patch.d4d79d4b8c51@nixpkgs.nixlore.dev>
References: <243116@nixpkgs.nixlore.dev> <243116.patch.d4d79d4b8c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243116#discussion_r1265576484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
> @@ -41,18 +82,26 @@ let
>              }
>            fi
>          done
> +        install -Dm644 ${./pianoteq.svg} $out/share/icons/hicolor/scalable/apps/pianoteq.svg
> +        for size in 16 32 64 128 256 512 1024; do
> +          dir=$out/share/icons/hicolor/"$size"x"$size"/apps
> +          mkdir -p $dir
> +          inkscape -w $size -h $size ${./pianoteq.svg} -o $dir/pianoteq.png

Is there a more lightweight alternative to inkscape?
