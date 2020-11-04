From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sublime-music: 0.11.7 -> 0.11.10
Date: Wed, 04 Nov 2020 18:12:44 +0000
Message-ID: <99663.rc517538359@nixpkgs.nixlore.dev>
In-Reply-To: <99663.rc517257884@nixpkgs.nixlore.dev>
References: <99663@nixpkgs.nixlore.dev> <99663.rc517257884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99663#discussion_r517538359
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -51,10 +52,20 @@ python3Packages.buildPythonApplication rec {
>    # https://github.com/NixOS/nixpkgs/issues/56943
>    strictDeps = false;
>  
> +  postInstall = ''
> +    install -Dm444 sublime-music.desktop      -t $out/share/applications

I believe that if you make the paths relative like

https://github.com/MeanEYE/Sunflower/blob/3c45a4cbd28b785d3d49f3fc0dca5e8227ee5d29/setup.py#L29-L33

it will just install it to whatever path user specifies with `--prefix`. It is setuptools specific, though.

Most Python projects I have seen migrated to Meson. For example: https://gitlab.gnome.org/GNOME/gnome-music
