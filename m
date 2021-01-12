From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Tue, 12 Jan 2021 19:21:26 +0000
Message-ID: <109064.rc556016431@nixpkgs.nixlore.dev>
In-Reply-To: <109064.rc555740525@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.rc555740525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r556016431
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abuse/default.nix b/pkgs/games/abuse/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [ copyDesktopItems ];
> +  buildInputs       = [ SDL SDL_mixer freepats ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Side-scroller action game that pits you against ruthless alien killers";
> +    homepage    = "http://abuse.zoy.org/";
> +    license     = with licenses; [ publicDomain gpl2Plus wtfpl unfree ];

Where did you get that from? I also looked at COPYING. It says:

    data/sfx/*:
    data/music/*:
       Copyright (c) 1995 Bobby Prince <bobby@bpmusic.com>
       Bobby gave Debian permission to redistribute these files.

Also, abuse got removed from Debian from what appears to be licensing issues. (I didn't dig further.) I take this as an indication that abuse is not completely free, at least not in the eyes of the Debian maintainers. What do you think?
