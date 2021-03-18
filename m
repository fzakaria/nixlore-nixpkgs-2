From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Thu, 18 Mar 2021 20:21:33 +0000
Message-ID: <109146.rc597215423@nixpkgs.nixlore.dev>
In-Reply-To: <109146.patch.7d927c544869@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev> <109146.patch.7d927c544869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#discussion_r597215423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sdlpop/default.nix b/pkgs/games/sdlpop/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config makeWrapper copyDesktopItems ];
> +  buildInputs = [ SDL2 SDL2_image ];
> +
> +  makeFlags = [ "-C" "src" ];
> +
> +  preBuild = ''
> +    substituteInPlace src/Makefile --replace "CC = gcc" "CC ?= gcc"

```suggestion
    substituteInPlace src/Makefile --replace "CC = gcc" "CC=${stdenv.cc.targetPrefix}cc"
```
