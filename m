From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make valgrind an optional dependency
Date: Tue, 30 Nov 2021 11:43:38 +0000
Message-ID: <147997.rc759197287@nixpkgs.nixlore.dev>
In-Reply-To: <147997.rc759195423@nixpkgs.nixlore.dev>
References: <147997@nixpkgs.nixlore.dev> <147997.rc759195423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147997#discussion_r759197287
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -131,6 +131,9 @@ let
>      ++ lib.optional pulseTunnelSupport libpulseaudio
>      ++ lib.optional zeroconfSupport avahi;
>  
> +    # Optional check dependency.
> +    checkInputs = lib.optional withValgrind valgrind;

> Currently `valgrind` is only used in [an optional test](https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/0.3.40/test/meson.build#L109).
