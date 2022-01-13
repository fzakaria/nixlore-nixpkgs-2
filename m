From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: init at 1.1
Date: Thu, 13 Jan 2022 12:26:34 +0000
Message-ID: <154828.rc783911243@nixpkgs.nixlore.dev>
In-Reply-To: <154828.rc783726997@nixpkgs.nixlore.dev>
References: <154828@nixpkgs.nixlore.dev> <154828.rc783726997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154828#discussion_r783911243
X-GitHub-Login: liclac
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

Yep, you're right - that's what I thought, but for some reason, it didn't work until I moved it to `buildInputs`. I think that must've been something else though, because it works fine if I move it back.
