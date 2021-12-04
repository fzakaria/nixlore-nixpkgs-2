From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Sat, 04 Dec 2021 12:58:10 +0000
Message-ID: <142882.c986023227@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-986023227
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov see @Elinvention's comment. It seems that the issue has been fixed upstream. Now we're waiting for the next release and this should be fixed.

As a sidenote, I've tried manually adding the patch like this:
```nix
  nixpkgs.overlays = [
    (final: prev: {
      gnome.gdm = prev.gnome.gdm.overrideAttrs (o: { patches = o.patches ++ [ ../pkgs/patches/gdm.patch ]; });
    })
  ];
```
but this causes `gnome-shell` not to build anymore:
```sh
error: attribute 'gnome-shell' missing

       at /nix/store/ypirn5v82ry7q8j8s089cx246w1k4gg3-source/nixos/modules/services/x11/desktop-managers/gnome.nix:433:9:

          432|       xdg.portal.extraPortals = [
          433|         pkgs.gnome.gnome-shell
             |         ^
          434|       ];
```
