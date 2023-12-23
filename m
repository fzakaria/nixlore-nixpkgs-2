From: "iliana" <iliana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boilr: init at 1.9.4
Date: Sat, 23 Dec 2023 06:12:56 +0000
Message-ID: <247991.rc1435497644@nixpkgs.nixlore.dev>
In-Reply-To: <247991.r1795404275@nixpkgs.nixlore.dev>
References: <247991@nixpkgs.nixlore.dev> <247991.r1795404275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247991#discussion_r1435497644
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boilr/default.nix b/pkgs/games/boilr/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  buildInputs = rpathLibs;
> +
> +  postInstall = ''
> +    patchelf --add-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/boilr
> +  '';

```suggestion
  postInstall = ''
    patchelf --add-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/boilr
    install -Dpm 0644 flatpak/io.github.philipk.boilr.desktop $out/share/applications/boilr.desktop
    install -Dpm 0644 resources/io.github.philipk.boilr.png $out/share/icons/io.github.philipk.boilr.png
  '';
```
