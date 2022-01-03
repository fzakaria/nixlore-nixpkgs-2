From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latex: CJK font broken in Mac
Date: Mon, 03 Jan 2022 22:24:02 +0000
Message-ID: <152355.c1004399079@nixpkgs.nixlore.dev>
In-Reply-To: <152355@nixpkgs.nixlore.dev>
References: <152355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152355#issuecomment-1004399079
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as packaged ttf/otf fonts go, there are some available in texlive:
```
ls $(nix-build '<nixpkgs>' -A texlive.combined.scheme-full --no-out-link)/share/texmf/fonts/{truetype,opentype}
```
(note that we don't do anything to make fontconfig aware of those, you might have to enable those manually)

There are also individual fonts packaged in https://github.com/NixOS/nixpkgs/tree/master/pkgs/data/fonts

If you are talking about the Songti and Kaiti fonts, those might be purely commercial and not available for download. You can opt to use some similar free alternatives.
