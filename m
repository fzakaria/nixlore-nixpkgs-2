From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: init at 1.1
Date: Thu, 13 Jan 2022 08:22:28 +0000
Message-ID: <154828.rc783726997@nixpkgs.nixlore.dev>
In-Reply-To: <154828.patch.6948bb31e9d5@nixpkgs.nixlore.dev>
References: <154828@nixpkgs.nixlore.dev> <154828.patch.6948bb31e9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154828#discussion_r783726997
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/syncterm/default.nix b/pkgs/applications/terminal-emulators/syncterm/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "RELEASE=1"
> +    "USE_SDL_AUDIO=1"
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config SDL2 perl unzip ]; # SDL2 for `sdl2-config`.
> +  buildInputs = [ autoPatchelfHook ncurses SDL2 ]

`autoPatchelfHook` should probably be in `nativeBuildInputs` instead.
