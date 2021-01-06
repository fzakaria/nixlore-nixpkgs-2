From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Wed, 06 Jan 2021 20:51:36 +0000
Message-ID: <90705.c755676735@nixpkgs.nixlore.dev>
In-Reply-To: <90705@nixpkgs.nixlore.dev>
References: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705#issuecomment-755676735
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this again and apparently only 2 fonts are really needed, Symbol and Zapf Dingbats. https://freedesktop.org/wiki/Software/poppler/#suggestedfontconfigfontsubstitutions

So we have 2 options:

1. Package the URW fonts (there are [fontconfig aliases](https://github.com/ArtifexSoftware/urw-base35-fonts/tree/master/fontconfig) which do as poppler recommends, Standard Symbols PS / D050000L) 
2. Alias the fonts to some other font that has the Unicode characters, e.g. DejaVu Sans
