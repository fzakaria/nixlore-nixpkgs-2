From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Sun, 04 Jun 2023 08:28:17 +0000
Message-ID: <222229.c1575466411@nixpkgs.nixlore.dev>
In-Reply-To: <222229@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#issuecomment-1575466411
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect b5d2d701d1e983fe82770905e8fce703ba38caa3 ` nixos/fontconfig: refactor antialias option for fontconfig 2.14.1` broke `system` generation for me in `staging`:

```
$ nix build -f nixos system -L
...
fontconfig-conf> ln: failed to create symbolic link 'dst/': No such file or directory
```

My `fontconfig`-related setup is:

```nix
{ pkgs, ... }:
{
  # These should be defaults. Keep them handy aroud to play with it:
  fonts.fontconfig.antialias = true;
  fonts.fontconfig.hinting.enable = true;
  fonts.fontconfig.subpixel.lcdfilter = "default";
  fonts.fontconfig.subpixel.rgba = "rgb";
  # This is usually disabled by default:
  fonts.fontconfig.hinting.autohint = true;
}
```
