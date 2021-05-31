From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] CorsixTH
Date: Mon, 31 May 2021 00:45:25 +0000
Message-ID: <124286.rc642153391@nixpkgs.nixlore.dev>
In-Reply-To: <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev> <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286#discussion_r642153391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/corsix-th/level-edit.nix b/pkgs/games/corsix-th/level-edit.nix
> @@ -0,0 +1,40 @@
> [...]
> +    installPhase = ''
> +        mkdir -p $out/bin $out/share/java
> +
> +        cp dist/LevelEdit.jar $out/share/java
> +
> +        makeWrapper ${openjdk11}/bin/java $out/bin/${pname} \
> +            --add-flags "-jar $out/share/java/LevelEdit.jar" \
> +            --prefix PATH : "$wrappedPath"

```suggestion
          --add-flags "-jar $out/share/java/LevelEdit.jar" \
          --prefix PATH : "$wrappedPath"
```
