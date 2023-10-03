From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: reduce closure size when enableX11 = false
Date: Tue, 03 Oct 2023 15:20:19 +0000
Message-ID: <257413.rc1344293383@nixpkgs.nixlore.dev>
In-Reply-To: <257413.patch.1b94c25f6367@nixpkgs.nixlore.dev>
References: <257413@nixpkgs.nixlore.dev> <257413.patch.1b94c25f6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257413#discussion_r1344293383
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
> @@ -26,9 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  nativeBuildInputs = [ glib wrapGAppsHook ocamlPackages.ocaml ]
> -    ++ lib.optional enableX11 copyDesktopItems;
> -  buildInputs = [ gsettings-desktop-schemas ncurses zlib ]
> +  nativeBuildInputs = [ ocamlPackages.ocaml ]
> +    ++ lib.optionals enableX11 [ copyDesktopItems wrapGAppsHook ];
> +  buildInputs = [ ncurses zlib ]
> +    ++ lib.optional enableX11 gsettings-desktop-schemas
>      ++ lib.optional stdenv.isDarwin Cocoa;

Nit: Unless there is a deeper meaning behind there being exactly one element in the list, I prefer `optionals [ ... ]`.
