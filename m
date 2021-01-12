From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Tue, 12 Jan 2021 14:59:00 +0000
Message-ID: <109064.rc555835478@nixpkgs.nixlore.dev>
In-Reply-To: <109064.rc555740525@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.rc555740525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r555835478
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

It isn't, I was under the impression that there is no consistent usage of the license field in case more than one license is listed. Sometimes it means "or" (I can pick which license to use, at my discretion), sometimes it means "some parts are such others are such". But I have not seen any written notice on the recommended usage.

Should I change this to just unfree?
