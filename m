From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Thu, 17 Mar 2022 13:50:06 +0000
Message-ID: <155044.c1070948229@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1070948229
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the problem has to do with the fact that `xfig` uses URW fonts distributed with `ghostscript`. I've tried adding
```
fonts.enableGhostscriptFonts = true;
fonts.fontconfig.allowType1 = true;
```
without success. The `ghostscript` path never showed up in the log of `Xorg` (displayed with `journalctl`).

Looking at `nixos/modules/services/x11/xserver.nix` I see
```
fontsForXServer =
    config.fonts.fonts ++
    # We don't want these fonts in fonts.conf, because then modern,
    # fontconfig-based applications will get horrible bitmapped
    # Helvetica fonts.  It's better to get a substitution (like Nimbus
    # Sans) than that horror.  But we do need the Adobe fonts for some
    # old non-fontconfig applications.  (Possibly this could be done
    # better using a fontconfig rule.)
    [ pkgs.xorg.fontadobe100dpi
      pkgs.xorg.fontadobe75dpi
    ];
```
It would probably make sense to make the fonts used by the X server, but not by `fontconfig` programmable with some new option.

@LunNova,  @rnhmjoj I see you recently worked on other font issues. Maybe you could be of help here as well.
