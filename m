From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Mon, 31 Aug 2020 11:51:25 +0000
Message-ID: <96697.c683731810@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-683731810
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mkfontdir requires the file fonts.scale to consider scalable fonts, thus, mkfontscale should be run before.

Ah, I've always thought `fonts.dir` only included bitmap fonts and `fonts.scale` vector fonts, but mkfontdir(1) is pretty clear about this: thanks. I wonder if we whould change the order everywhere, there are tons of packages calling the two commands in the wrong order.

In any case, I'm not familiar with this modules: IIUC it should glue all fonts.{scale,dir,alias} together.
I don't understand some of the steps it's doing:

1. collects all `fonts.dir`, ttf and otf fonts to /share/X11-fonts (why not fonts.scale as well?)
2. removes all `fonts.{dir,scale,alias}
3. runs mkfont{dir,scale} in /share/X11-fonts (won't this only detect scalable fonts? the `find` command is not linking pfa, pfb, pcf, bdf, etc..)
4. concatenates all `fonts.alias` files and saves to /share/X11-fonts (makes sense)
