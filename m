From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imagemagick default system font
Date: Sat, 03 May 2025 08:05:26 +0000
Message-ID: <153884.c2848498524@nixpkgs.nixlore.dev>
In-Reply-To: <153884@nixpkgs.nixlore.dev>
References: <153884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153884#issuecomment-2848498524
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for shipping ImageMagick with at least one font available by default, otherwise imagemagick is not usable.

One workaround is to enable ghostscript support, which also includes ghostscript fonts:

```
  nixpkgs.overlays = with pkgs; [
    (
      final: prev:
      {
        imagemagick = prev.imagemagick.override {
          ghostscriptSupport = true;
        };
      }
    )
  ];
```
