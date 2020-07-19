From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify font PR review
Date: Sun, 19 Jul 2020 23:28:35 +0000
Message-ID: <93108.c660726274@nixpkgs.nixlore.dev>
In-Reply-To: <93108@nixpkgs.nixlore.dev>
References: <93108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93108#issuecomment-660726274
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little research. pango-view don't work.

A very good option seems [FontForges fontimage](https://fontforge.org/docs/fontutils/fontimage.html). It is actively maintained and supports pfa, pfb, pt3, sfd, ttf, otf, otb, t42, cef, cff, gsf, ttc, svg, ik, mf, woff and bdf files and [possibly more](https://fontforge.org/docs/appendices/bibliography.html).

`fontimage --o font.png --fontname --text "The quick brown fox jumps over the lazy dog." ~/.nix-profile/share/fonts/truetype/FiraCode-Bold.ttf`

![font](https://user-images.githubusercontent.com/91113/87887741-1c44e080-ca28-11ea-978c-5219a2af064c.png)

Another option might be [fontpreview](https://github.com/sdushantha/fontpreview). It's just a bash script and supports .otf, .ttf and .woff.

![Screenshot from 2020-07-20 16-45-47](https://user-images.githubusercontent.com/91113/87951813-5bffdc80-caa9-11ea-88a0-93acea8d2bf0.png)
