From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhexen2: init at 1.5.9
Date: Fri, 02 Apr 2021 23:49:26 +0000
Message-ID: <118368.rc606509418@nixpkgs.nixlore.dev>
In-Reply-To: <118368.patch.32b1dddd1835@nixpkgs.nixlore.dev>
References: <118368@nixpkgs.nixlore.dev> <118368.patch.32b1dddd1835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118368#discussion_r606509418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uhexen2/default.nix b/pkgs/games/uhexen2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    make -C h2patch/
> +  '';
> +
> +  installPhase = ''
> +    cd engine/hexen2
> +    install -Dm755 glhexen2 hexen2 server/h2ded -t $out/bin
> +    cd ../hexenworld
> +    install -Dm755 client/glhwcl client/hwcl server/hwsv -t $out/bin

```suggestion
    install -Dm755 engine/hexenworld/{client/glhwcl,client/hwcl,server/hwsv} -t $out/bin
```
