From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New games!
Date: Mon, 10 Jan 2022 22:39:02 +0000
Message-ID: <154331.rc781628150@nixpkgs.nixlore.dev>
In-Reply-To: <154331.patch.7432c431c73a@nixpkgs.nixlore.dev>
References: <154331@nixpkgs.nixlore.dev> <154331.patch.7432c431c73a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154331#discussion_r781628150
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/the-legend-of-edgar/default.nix b/pkgs/games/the-legend-of-edgar/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "PREFIX=${placeholder "out"}"
> +    "BIN_DIR=${placeholder "out"}/bin/"
> +  ];
> +
> +  # TODO: remove the setting below when the next version arrives
> +  # https://github.com/riksweeney/edgar/pull/57
> +  preBuild = ''
> +    export CFLAGS=`sdl2-config --cflags`

```suggestion
    export CFLAGS=$(sdl2-config --cflags)
```
Generally preferred
