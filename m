From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafx2: rename output binary
Date: Tue, 27 Jun 2023 21:45:51 +0000
Message-ID: <239612.rc1244400891@nixpkgs.nixlore.dev>
In-Reply-To: <239612.patch.adcc9adfec23@nixpkgs.nixlore.dev>
References: <239612@nixpkgs.nixlore.dev> <239612.patch.adcc9adfec23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239612#discussion_r1244400891
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
> @@ -37,12 +37,16 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "-C src" ];
>    installFlags = [ "-C src" "PREFIX=$(out)" ];
>  
> +  postInstall = ''
> +    mv $out/bin/grafx2-sdl $out/bin/grafx2
> +  '';

this should probably be a symlink so it doesn't break anything using the old binary name.
