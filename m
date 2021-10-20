From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Wed, 20 Oct 2021 13:32:12 +0000
Message-ID: <141264.rc732781088@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc732497047@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc732497047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r732781088
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/client-gnome.nix b/pkgs/applications/networking/instant-messengers/jami/client-gnome.nix
> @@ -31,11 +32,15 @@ stdenv.mkDerivation {
> [...]
>      cmake
> -    wrapQtAppsHook
>      wrapGAppsHook
>    ];
> +  # Needed because jami-libclient propagates qtbase which is also needed here
> +  # from some reason. Eventually qt wrapping is not needed for this package and
> +  # it does not depend on qt.
> +  dontWrapQtApps = true;

It doesn't work. With this the client can't find the settings. I can't create an account.
