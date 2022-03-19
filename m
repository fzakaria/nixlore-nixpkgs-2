From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Sat, 19 Mar 2022 10:41:42 +0000
Message-ID: <155044.c1072986452@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1072986452
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried adding
```
programs.xwayland.enable = true;
fonts.fontDir.enable = true;
fonts.enableGhostscriptFonts = true;
fonts.fontconfig.allowType1 = true;
```
but the URW fonts provided by `ghostscript` do not appear in `/run/current-system/sw/share/X11/fonts/` and `Xwayland` don't find them. I've also tried adding
```
  fonts.fonts = [
    pkgs.ghostscript
  ];
```
with the same result.
