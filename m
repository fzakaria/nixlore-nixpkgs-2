From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Wed, 21 Jun 2023 13:18:15 +0000
Message-ID: <185825.rc1236990800@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc1235265959@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc1235265959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r1236990800
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    ];
> +
> +    postFixup = ''
> +      patchelf $out/bin/${pname} \
> +        --add-needed ${SDL2}/lib/libSDL2.so \
> +        --add-needed ${libGL}/lib/libGLX.so \
> +        --add-needed ${libGL}/lib/libGL.so \
> +        --add-needed ${gnutls.out}/lib/libgnutls.so \

I'm not sure what difference this makes, but I'll gladly implement it as it seems to work fine with it.
