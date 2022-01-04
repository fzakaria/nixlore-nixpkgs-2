From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 10:22:34 +0000
Message-ID: <153364.rc777970868@nixpkgs.nixlore.dev>
In-Reply-To: <153364.patch.f3369c69773f@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev> <153364.patch.f3369c69773f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#discussion_r777970868
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -1,91 +1,86 @@
> [...]
> -  postInstall = ''
> -    # Do automake's job manually
> -    substitute xdg/pinta.desktop.in xdg/pinta.desktop \
> +    # Fix and copy desktop file
> +    # TODO: fix this propely by using the autoreconf+pkg-config build system
> +    # from upstream
> +    mkdir -p $out/share/applications
> +    substitute $src/xdg/pinta.desktop.in $out/share/applications/Pinta.desktop \

Drop the `$src/`, it is already in the build directory.
