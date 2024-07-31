From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Hinted version of `noto-fonts`
Date: Wed, 31 Jul 2024 16:31:25 +0000
Message-ID: <247018.c2260919112@nixpkgs.nixlore.dev>
In-Reply-To: <247018@nixpkgs.nixlore.dev>
References: <247018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247018#issuecomment-2260919112
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mathnerd314 do you know if there's any magic commands they pass to the autohinter, specifically for Noto (idk if that's even possible, considering its an "auto"hinter).

I think this is the code: [old code](https://github.com/notofonts/nototools/blob/808cea3121e72fba9e9f62f48d48447a00da6ab2/nototools/autofix_for_phase3.py#L324) [newer code](https://github.com/notofonts/noto-source/blob/ec575e4a32479faae41f314da4d3e9c2eb107d21/misc_scripts/publish-one-noto-font.sh#L54) [newest code](https://github.com/googlefonts/gftools/blob/cba6fd5a9e3b8d243acc95f6039cbdb60496928a/Lib/gftools/builder/autohint.py#L74). Looks like default options plus a script tag. Apparently they custom-patched ttfautohint to support script tags just for Noto https://www.youtube.com/watch?v=LZ-PZDy8WHY

> Reading up on it a little bit [here](https://glyphsapp.com/learn/hinting-truetype-autohinting) it seems like autohinting is _not_ recommended for display fonts, but I would assume Google has done their research..

I see that line, but Noto is not a display font. "Display" means a font intended for large sizes, like an h1 heading https://fonts.google.com/knowledge/glossary/display What is relevant is the line "TrueType autohinting is an easy and effective way to improve the on-screen legibility of your font on Windows."  Note "Windows" there, Linux is sort of second-class when it comes to autohinting. Some people even do not like hinted fonts.

The other relevant line is "In its current state, ttfautohint is not compatible with the Variable Font export. So everything you read in this tutorial applies to static TTF exports only." That's IMO the biggest thing, the variable fonts are much smaller than the TTF / OTF files (hinted or unhinted). So from a distribution perspective, it would make a lot more sense to get fontconfig set up properly than to try to ship dual unhinted+hinted font versions. Not only could the fontconfig address autohinting but also it could merge the Noto fonts into a mega-font (currently font fallback doesn't quite work properly, e.g. you will not necessarily get Noto Sans Arabic if the font is Noto Sans but the text is Arabic) I have experimented with this but I am not that familiar with fontconfig so I haven't made a PR.
