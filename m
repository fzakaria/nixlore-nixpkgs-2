From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 10:29:03 +0000
Message-ID: <133542.rc1452195488@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.a270c43ea1a8@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.a270c43ea1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452195488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12068,13 +12068,13 @@ with pkgs;
> [...]
>  
> -  pinentry-curses = (lib.getOutput "curses" pinentry);
> -  pinentry-emacs = (lib.getOutput "emacs" pinentry);
> -  pinentry-gtk2 = (lib.getOutput "gtk2" pinentry);
> -  pinentry-qt = (lib.getOutput "qt" pinentry);
> -  pinentry-gnome = (lib.getOutput "gnome3" pinentry);
> +  pinentry-curses = pinentryFlavors.curses;
> +  pinentry-emacs = pinentryFlavors.curses;

that should probably be pinentry emacs
