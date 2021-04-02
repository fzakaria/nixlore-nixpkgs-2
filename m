From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhexen2: init at 1.5.9
Date: Fri, 02 Apr 2021 23:48:58 +0000
Message-ID: <118368.rc606509185@nixpkgs.nixlore.dev>
In-Reply-To: <118368.patch.32b1dddd1835@nixpkgs.nixlore.dev>
References: <118368@nixpkgs.nixlore.dev> <118368.patch.32b1dddd1835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118368#discussion_r606509185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uhexen2/default.nix b/pkgs/games/uhexen2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    make -C h2patch/
> +  '';
> +
> +  installPhase = ''
> +    cd engine/hexen2
> +    install -Dm755 glhexen2 hexen2 server/h2ded -t $out/bin
> +    cd ../hexenworld

```suggestion
    install -Dm755 engine/hexen2/{glhexen2,hexen2,server/h2ded} -t $out/bin
```
