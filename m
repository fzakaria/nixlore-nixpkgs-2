From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver fails to start with fonts.fontDir.enable = true;
Date: Wed, 21 Oct 2020 12:09:48 +0000
Message-ID: <101196.c713523098@nixpkgs.nixlore.dev>
In-Reply-To: <101196@nixpkgs.nixlore.dev>
References: <101196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101196#issuecomment-713523098
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on master (with #101246 applied): As stated in the op, no, with the default fonts enabled this does not happen as then fonts.fonts include xorg.fontmiscmisc (which contains the font X is having trouble finding).

It similarly doesn't happen if you change fonts to:
```
  fonts = {
    fonts = with pkgs; [
      xorg.fontmiscmisc      
      terminus_font
    ];

    enableDefaultFonts = false;
    fontDir.enable = true;
  };
```

What's odd to me is that this will work:
```
  fonts = {
    fonts = with pkgs; [
     liberation_ttf
    ];

    enableDefaultFonts = false;
    fontDir.enable = true;
  };
```
Or if terminus_font is replaced with tamsyn (another pcf.gz bitmap font).

Both of which also, much like https://github.com/NixOS/nixpkgs/issues/101196#issuecomment-713507917, results in a fontDir lacking fixed (9x18-ISO8859-1.pcf.gz according to fc-match)
