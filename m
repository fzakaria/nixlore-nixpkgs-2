From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedroid: init at 1.2.1
Date: Fri, 22 Jan 2021 09:45:20 +0000
Message-ID: <110433.rc562509953@nixpkgs.nixlore.dev>
In-Reply-To: <110433.patch.85007d94fbf4@nixpkgs.nixlore.dev>
References: <110433@nixpkgs.nixlore.dev> <110433.patch.85007d94fbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110433#discussion_r562509953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedroid/default.nix b/pkgs/games/freedroid/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeBuildInputs = [ autoconf automake copyDesktopItems imagemagick ];
> +  buildInputs = [
> +    SDL SDL_image SDL_gfx
> +    (SDL_mixer.override { enableMusicMod = true; })
> +    libjpeg libpng libvorbis zlib
> +  ];
> +
> +  postPatch = "touch NEWS";

```suggestion
  postPatch = ''
    touch NEWS
  '';
```
