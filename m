From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trigger-control: init at unstable-2023-06-18
Date: Wed, 21 Jun 2023 11:58:56 +0000
Message-ID: <238758.rc1236883399@nixpkgs.nixlore.dev>
In-Reply-To: <238758.patch.a075eb3ba925@nixpkgs.nixlore.dev>
References: <238758@nixpkgs.nixlore.dev> <238758.patch.a075eb3ba925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238758#discussion_r1236883399
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/trigger-control/default.nix b/pkgs/tools/games/trigger-control/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    substituteInPlace trigger-control.cpp --replace "/usr/share/fonts/" "${dejavu_fonts}/share/fonts/"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp trigger-control $out/bin

nitpick, but this should probably be using the `install` command.
