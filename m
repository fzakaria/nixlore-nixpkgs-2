From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boilr: init at 1.9.4
Date: Sun, 07 Apr 2024 09:58:57 +0000
Message-ID: <247991.rc1554888039@nixpkgs.nixlore.dev>
In-Reply-To: <247991.patch.bbe8b150882d@nixpkgs.nixlore.dev>
References: <247991@nixpkgs.nixlore.dev> <247991.patch.bbe8b150882d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247991#discussion_r1554888039
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boilr/package.nix b/pkgs/by-name/bo/boilr/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeBuildInputs = [ perl ];
> +
> +  buildInputs = rpathLibs;
> +
> +  postInstall = ''
> +    patchelf --add-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/boilr
> +    install -Dpm 0644 flatpak/io.github.philipk.boilr.desktop $out/share/applications/boilr.desktop
> +    install -Dpm 0644 resources/io.github.philipk.boilr.png $out/share/icons/io.github.philipk.boilr.png

```suggestion
    install -Dpm 0644 resources/io.github.philipk.boilr.png $out/share/pixmaps/io.github.philipk.boilr.png
```
icons are usually for organized icon themes. You can also install them to `icons/hicolor/<>x<>/apps/`. Also see https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html
