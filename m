From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellaris: init at 3.1.2.50367
Date: Mon, 15 Nov 2021 11:59:04 +0000
Message-ID: <141610.rc749259711@nixpkgs.nixlore.dev>
In-Reply-To: <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
References: <141610@nixpkgs.nixlore.dev> <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141610#discussion_r749259711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stellaris/default.nix b/pkgs/games/stellaris/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    gdk_pixbuf
> +    stdenv.cc.cc.lib
> +    glib
> +    expat
> +    (vivaldi-widevine.overrideAttrs (super: {
> +      installPhase = ''
> +        ${super.installPhase}
> +        install -vD libwidevinecdm.so $out/lib/libwidevinecdm.so

I think we should move this into vivaldi-widevine. Probably more package need that change.
