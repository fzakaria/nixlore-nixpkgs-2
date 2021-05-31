From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] CorsixTH
Date: Mon, 31 May 2021 00:47:29 +0000
Message-ID: <124286.rc642153717@nixpkgs.nixlore.dev>
In-Reply-To: <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev> <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286#discussion_r642153717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/corsix-th/corsix-th.nix b/pkgs/games/corsix-th/corsix-th.nix
> @@ -0,0 +1,80 @@
> [...]
> +        cp -a "${lua.packageDir}"/. $out/share/corsix-th/
> +    '';
> +
> +    postInstall = ''
> +        mkdir -p $out/share/bin
> +        mv $out/bin/${baseName} $out/share/bin
> +        makeWrapper $out/share/bin/${baseName} $out/bin/${baseName} \
> +            --set SDL_SOUNDFONTS ${soundfont-fluid.outPath}/share/soundfonts/FluidR3_GM2-2.sf2

```suggestion
          --set SDL_SOUNDFONTS ${soundfont-fluid.outPath}/share/soundfonts/FluidR3_GM2-2.sf2
```
