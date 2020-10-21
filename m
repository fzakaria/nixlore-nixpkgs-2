From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver fails to start with fonts.fontDir.enable = true;
Date: Wed, 21 Oct 2020 11:40:27 +0000
Message-ID: <101196.c713507917@nixpkgs.nixlore.dev>
In-Reply-To: <101196@nixpkgs.nixlore.dev>
References: <101196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101196#issuecomment-713507917
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can replicate it with this using build-vm:
```nix
{ config, pkgs, ...}:

{
  fonts = {
    fonts = with pkgs; [
      terminus_font
    ];

    enableDefaultFonts = false;
    fontDir.enable = true;
  };

  services.xserver = {
    enable = true;
    autorun = false;
    displayManager.startx.enable = true;
  };

  users.users.a = {
    password = "a";
    isNormalUser = true;
  };
}
```

I didn't notice this yesterday, but it looks like terminus_font is partly responsible as replacing it with noto-fonts for instance works fine.

```
$ nixos-version
21.03pre248242.72ac8255dc5 (Okapi)
```
