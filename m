From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Thu, 21 Oct 2021 07:33:21 +0000
Message-ID: <141264.rc733395960@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc732497047@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc732497047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r733395960
X-GitHub-Login: doronbehar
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

> In fact the account is created but it seems it just can't find it.

I doubt that it's related to the issue because qt wrapping takes care of qt plugins that are needed to run qt gui components, and these are not needed for this application..
