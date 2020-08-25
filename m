From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Tue, 25 Aug 2020 14:51:10 +0000
Message-ID: <95797.rc476510655@nixpkgs.nixlore.dev>
In-Reply-To: <95797.patch.983f28360067@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev> <95797.patch.983f28360067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#discussion_r476510655
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hivelytracker/default.nix b/pkgs/applications/audio/hivelytracker/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  makeFlags = [ "-f Makefile.linux" "PREFIX=$(out)" ];
> +
> +  NIX_CFLAGS_COMPILE =
> +    "-I${SDL}/include/SDL \
> +     -I${SDL_image}/include/SDL \
> +     -I${SDL_ttf}/include/SDL \
> +     -I${gtk2.dev}/include/gtk-2.0 \
> +     -I${glib.dev}/include/glib-2.0";

I think this'd be a little nicer, assuming the Darwin version doesn't use GTK2.

```suggestion
  NIX_CFLAGS_COMPILE = stdenv.lib.concatStringsSep " " ([
    "-I${SDL}/include/SDL"
    "-I${SDL_image}/include/SDL"
    "-I${SDL_ttf}/include/SDL"
  ]
  ++ stdenv.lib.optionals (stdenv.hostPlatform.isLinux) [
    "-I${gtk2.dev}/include/gtk-2.0"
    "-I${glib.dev}/include/glib-2.0"
  ]);
```
