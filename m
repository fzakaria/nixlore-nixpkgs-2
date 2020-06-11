From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium seems blurry since 81 -> 83 update
Date: Thu, 11 Jun 2020 02:24:10 +0000
Message-ID: <89512.c642366407@nixpkgs.nixlore.dev>
In-Reply-To: <89512@nixpkgs.nixlore.dev>
References: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-642366407
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos:
> Can you check that value on your setup (e.g. as described in the [Arch wiki](https://wiki.archlinux.org/index.php/Xorg#Display_size_and_DPI))?

```
$ nix-env -iA nixos.xorg.xdpyinfo
...
$ xdpyinfo | grep -B2 resolution
screen #0:
  dimensions:    1920x1080 pixels (508x285 millimeters)
  resolution:    96x96 dots per inch
```
"1920x1080 pixels" looks correct, but I don't know the dimensions of the display in millimeters. (I imagine I can find them if they're important.)

I'm using the i3 window manager without Wayland.  I don't believe I set DPI anywhere — a case-insensitive search for "dpi" in my NixOS configuration returns nothing, and I don't have a `~/.Xresources` file.
