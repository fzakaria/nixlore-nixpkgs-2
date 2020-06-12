From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Fri, 12 Jun 2020 07:38:20 +0000
Message-ID: <89689.rc439257988@nixpkgs.nixlore.dev>
In-Reply-To: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r439257988
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/unstable.nix b/pkgs/development/tools/minipro/unstable.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    export PKG_CONFIG="${pkg-config}/bin/pkg-config";
> +    substituteInPlace Makefile --replace '$(shell date "+%Y-%m-%d %H:%M:%S %z")' "1970-01-01 00:00:00 +0000"
> +  '';
> +
> +  buildPhase = ''

Could be using `makeFlags` for this.
```suggestion
  makeFlags = [ "-e minipro" ];
```
