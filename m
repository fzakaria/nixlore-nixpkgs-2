From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enigma: init at 1.21
Date: Sun, 21 Feb 2021 04:12:47 +0000
Message-ID: <108902.rc579746918@nixpkgs.nixlore.dev>
In-Reply-To: <108902.rc579746701@nixpkgs.nixlore.dev>
References: <108902@nixpkgs.nixlore.dev> <108902.rc579746701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108902#discussion_r579746918
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/enigma/default.nix b/pkgs/games/enigma/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # For some reason (might be related to the alpha status), some includes
> +  # which are required by lib-src/enigma-core are not picked up by the
> +  # configure script. Hence we add them manually.
> +  CPPFLAGS = "-I${SDL2.dev}/include/SDL2 -I${SDL2_ttf}/include/SDL2 -I${SDL2_image}/include/SDL2 -I${SDL2_mixer}/include/SDL2";
> +
> +  postInstall = ''
> +    rm -r $out/include
> +    wrapProgram $out/bin/enigma --prefix PATH : "${stdenv.lib.makeBinPath [ xdg_utils ]}"

Fixed in https://github.com/NixOS/nixpkgs/pull/113865.
