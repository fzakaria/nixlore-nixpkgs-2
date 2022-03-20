From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Sun, 20 Mar 2022 17:30:51 +0000
Message-ID: <155044.c1073297196@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1073297196
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The used `xwayland` binary uses the following built-in font paths:
```
/nix/store/vikpqndvdgn7p4bgcrb45jcnfsaycjqh-font-util-1.3.1/share/fonts/X11/misc
/nix/store/vikpqndvdgn7p4bgcrb45jcnfsaycjqh-font-util-1.3.1/share/fonts/X11/TTF
/nix/store/vikpqndvdgn7p4bgcrb45jcnfsaycjqh-font-util-1.3.1/share/fonts/X11/OTF
/nix/store/vikpqndvdgn7p4bgcrb45jcnfsaycjqh-font-util-1.3.1/share/fonts/X11/Type1
/nix/store/vikpqndvdgn7p4bgcrb45jcnfsaycjqh-font-util-1.3.1/share/fonts/X11/100dpi
/nix/store/vikpqndvdgn7p4bgcrb45jcnfsaycjqh-font-util-1.3.1/share/fonts/X11/75dpi
```
but those directories do not exist! 

What do you think of specifying `/run/current-system/sw/share/X11/fonts,built-ins` instead of `""` as the default font path in `pkgs/servers/x11/xorg/xwayland.nix` 
```
...
, defaultFontPath ? "" }:
...
```
This way if we set `fonts.fontDir.enable = true` at least it points to a sensible location without having to rebuild many derivations.
