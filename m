From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom: init at 1.3.1
Date: Tue, 28 Dec 2021 15:38:25 +0000
Message-ID: <152454.rc775964347@nixpkgs.nixlore.dev>
In-Reply-To: <152454.patch.4f209920e3af@nixpkgs.nixlore.dev>
References: <152454@nixpkgs.nixlore.dev> <152454.patch.4f209920e3af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152454#discussion_r775964347
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bugdom/default.nix b/pkgs/games/bugdom/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  configurePhase = ''
> +    cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
> +  '';
> +
> +  buildPhase = ''
> +    cmake --build build
> +  '';
> +

The default cmake code will run this. The current code also doesn't honor enableParallelBuilding, cmakeFlags, makeFlags etc.

```suggestion
```
