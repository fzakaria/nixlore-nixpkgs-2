From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: fix hardware acceleration on Wayland
Date: Wed, 19 Jan 2022 19:54:05 +0000
Message-ID: <155447.rc788089108@nixpkgs.nixlore.dev>
In-Reply-To: <155447.patch.9086ae6dc2f7@nixpkgs.nixlore.dev>
References: <155447@nixpkgs.nixlore.dev> <155447.patch.9086ae6dc2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155447#discussion_r788089108
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
> @@ -119,12 +119,6 @@ in stdenv.mkDerivation {
>      cp -a opt/* $out/share
>      cp -a usr/share/* $out/share
>  
> -    # To fix --use-gl=egl:
> -    test -e $out/share/google/$appname/libEGL.so
> -    ln -s libEGL.so $out/share/google/$appname/libEGL.so.1

Oh, I should mention to document this here: `libEGL.so.1` can (and likely must) be dropped as it will be used from `libglvnd`. I thought this was a wrapper for ANGLE but either that isn't the case or the wrapper's compatible with libEGL from the system and can be replaced by it.

Anyway, the rest of those files don't seem to get used (at least on my system they weren't - according to strace).
