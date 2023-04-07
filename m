From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 07 Apr 2023 13:06:51 +0000
Message-ID: <221229.rc1160689147@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1160332187@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1160332187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1160689147
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,264 @@
> [...]
> -      "https://apps.ankiweb.net/downloads/current/${pname}-${version}-source.tgz"
> -      # "https://apps.ankiweb.net/downloads/current/${name}-source.tgz"
> -      # "http://ankisrs.net/download/mirror/${name}.tgz"
> -      # "http://ankisrs.net/download/mirror/archive/${name}.tgz"
> +  # run with 'python -m black' as part of the build process
> +  anki-build-python = python39.withPackages (ps: with ps; [
> +    pip
> +    black

I added a patch that removes the need for black.
