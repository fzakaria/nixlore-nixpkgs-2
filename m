From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 30 Nov 2022 18:33:42 +0000
Message-ID: <201951.c1332575812@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1332575812
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a quick glance at Weibo (which is comparably popular to Twitter) or similar will show huge amounts of Chinese-only content.

Alright, I guess we should use the [internet users by language](https://en.wikipedia.org/wiki/Languages_used_on_the_Internet#Internet_users_by_language)  numbers. That has English at 25.9% followed by Chinese at 19.4%. The formula is simply total number of speakers * percent population that uses the internet, so should include social media etc.

The naming `common`/`uncommon` was just what laalsaas liked, if you have a better scheme then we can use that. [SE](https://linguistics.stackexchange.com/questions/43100/is-there-a-collective-term-for-the-latin-cyrillic-and-greek-alphabets) suggests the terms Euroscript and LGC for the Latin-Greek-Cyrillic. For the other scripts there is not a good collective name. Probably we want a `-current`/`-historic` split, because nobody speaks the historic languages hence the historic languages actually can be gutted without offending anyone. Although CJK is still its own font.

Packaging sans and serif together like they are now is easiest, because there are some misc fonts that are not part of the main Noto Sans and Noto Serif families, discussed in [the FAQ](https://fonts.google.com/noto/use#faq). But they can be roughly categorized as sans or serif :

* the UI fonts have sans/serif in the name
* Noto Sans Adlam Unjoined, Noto Kufi Arabic, Noto Looped Lao, Noto Looped Thai, Noto Traditional Nushu are sans-ish
* Noto Naskh Arabic, Noto Nastaliq Urdu, Noto Rashi Hebrew are serif-ish

The easy option is to just pretend these are sans/serif. But properly speaking they should be split up into yet another package, because only Noto Sans is needed for KDE. I'll just ignore that idea for now. Then the packages would be `noto-sans-lgc`, `noto-sans-cjk`, `noto-sans-current`, `noto-sans-historic`, and `noto-sans-extra`, x2 for serif, plus the emoji font. Phew.

> I mostly just think that we should not ship a worse multilingual experience out of the box than e.g. Fedora, Ubuntu, macOS or Windows, and any UI issues should be addressed as UI issues.

Indeed, I think the default font set is where laalsaas gets outvoted. I still haven't merged my [`enableUnicodeCoverage` font switch](https://github.com/NixOS/nixpkgs/commit/c32be2f4190702dbbfb69fb71b328509e7e183a4) but defaulting that to true on desktop installs seems like a reasonable configuration. Then people who want to mess with slimmed down fonts and potential tofu can turn it off.

> Merging the fonts into a single UI entry seems fine as long as it doesn't break websites and applications that request the language-specific names (perhaps those could be included as separate but hidden entries, if that's necessary and viable), 

I just don't know fontconfig well enough to say if it's a viable solution. The Fedora maintainers say it's possible and should work great but they haven't actually done it for Noto. I guess I have to burn a weekend messing with my [Python script](https://github.com/NixOS/nixpkgs/blob/2e65d949908f3df63d7abfa07f9101f33971176c/pkgs/data/fonts/notofonts/analyze_scan.py) again to generate a fontconfig and see if it works.

Note that because there are the variant fonts, even if the merging worked perfectly, the font menu would still have ~20 Noto entries.
