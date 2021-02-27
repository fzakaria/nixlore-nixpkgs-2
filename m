From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sameboy: 0.13.6 -> 0.14.1
Date: Sat, 27 Feb 2021 23:38:59 +0000
Message-ID: <114583.rc584205768@nixpkgs.nixlore.dev>
In-Reply-To: <114583.rc584205062@nixpkgs.nixlore.dev>
References: <114583@nixpkgs.nixlore.dev> <114583.rc584205062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114583#discussion_r584205768
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/sameboy/default.nix b/pkgs/misc/emulators/sameboy/default.nix
> @@ -2,34 +2,30 @@
> [...]
> -  makeFlags = "CONF=release DATA_DIR=$(out)/share/sameboy/";
> +  makeFlags = [ "CONF=release" "CAN_INSTALL=true" "PREFIX=$(out)"
> +                "DATA_DIR=$(out)/share/sameboy/" ];
>  
> -  patchPhase = ''
> +  postPatch = ''
>      sed 's/-Werror //g' -i Makefile
>      sed 's@"libgtk-3.so"@"${gtk3}/lib/libgtk-3.so"@g' -i OpenDialog/gtk.c

Pushed a fix.
