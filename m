From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make valgrind an optional dependency
Date: Tue, 30 Nov 2021 11:41:19 +0000
Message-ID: <147997.rc759195423@nixpkgs.nixlore.dev>
In-Reply-To: <147997.patch.f70fe3569278@nixpkgs.nixlore.dev>
References: <147997@nixpkgs.nixlore.dev> <147997.patch.f70fe3569278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147997#discussion_r759195423
X-GitHub-Login: jtojnar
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

Valgrind headers are apparently vendored now so valgrind should not be needed on any platform:

https://gitlab.freedesktop.org/pipewire/pipewire/commit/d9cc1a25f179e43bd76b8f0bc80927a20de8ce55
