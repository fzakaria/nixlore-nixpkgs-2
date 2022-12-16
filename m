From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Fri, 16 Dec 2022 17:06:53 +0000
Message-ID: <206284.c1355229365@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1355229365
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Downloading them in advance would work fine but there a small handful (see `DOCFONTFILES` variable in `Makefile-fonts`)

I see now... These are a lot of fonts! Writing a hash to each one of them, and updating these would be tedious. I think the best approach would be to maintain separate, independent packages for the missing fonts. Iterating the fonts mentioned there, I can note the missing ones are:

#### Manual fonts

- [ ] `CormorantInfant-Italic.ttf CormorantInfant-Regular.ttf`
- [x] `GenBkBasR.ttf GenBkBasI.ttf GenBkBasB.ttf` - Nix pkg: `gentium-book-basic`
- [x] `Hack-Regular.ttf` - Nix pkg: `hack-font`
- [ ] `LateefGR-Regular.ttf`
- [x] `LibertinusMath-Regular.otf` - Nix pkg: `libertinus`
- [x] `LibertinusSerif-Regular.otf` - Nix pkg: `libertinus`
- [ ] `NotoSansCJK-Regular.ttc` - Available from some reason in `prusa-slicer` - not sure if it's a good place to use it from..
- [x] `NotoSansEthiopic-Regular.ttf` - Nix pkg: `noto-fonts`
- [x] `RobotoCondensed-Bold.ttf` - Nix pkg: `roboto`
- [ ] `Symbola.otf`

#### Test fonts

- [x] `Amiri-Regular.ttf` - Nix pkg: `amiri`
- [x] `AmiriQuran.ttf` - Nix pkg: `amiri`
- [ ] `AwamiNastaliq-Regular.ttf`
- [x] `LibertinusSans-Bold.otf` - Nix pkg: `libertinus`
- [x] `NotoNaskhArabic-Regular.ttf` - Nix pkg: `noto-fonts`
- [x] `NotoSansKannada-Regular.ttf` - Nix pkg: `noto-fonts`
- [x] `NotoSansMalayalam-Regular.ttf` - Nix pkg: `noto-fonts`
- [ ] `NotoSerifCJK-Regular.ttc` - Surprised it's not part of `noto-fonts`
- [ ] `SBL_Hbrw.ttf`
- [x] `TwemojiMozilla.ttf` - Nix pkgs: `thunderbird-unwrapped` `firefox-unwrapped`, `librewolf-unwrapped`

> In other news, why build the manual in the Nix build at all? It can just be skipped `--without-manual`, then if you really want a copy for the docs package just download it. A copy is posted on all releases alongside the source archive.

I think it's worth it building the manual with Nix, but perhaps this should be done at upstream's CI only, and it's not important enough to be managed here in Nixpkgs.
