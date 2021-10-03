From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: init at 0.95a-RC15
Date: Sun, 03 Oct 2021 00:11:40 +0000
Message-ID: <140064.rc720745441@nixpkgs.nixlore.dev>
In-Reply-To: <140064.patch.cfd7037d2a01@nixpkgs.nixlore.dev>
References: <140064@nixpkgs.nixlore.dev> <140064.patch.cfd7037d2a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140064#discussion_r720745441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r ./* $out
> +    rm -r $out/jre_linux # remove jre7
> +    rm $out/starfarer.api.zip
> +
> +    wrapProgram $out/starsector.sh \
> +      --prefix PATH : ${openjdk}/bin \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ openjdk ]} \
```
