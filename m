From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgbrd-grabber: 7.5.1 -> 7.6.2
Date: Mon, 08 Nov 2021 17:04:38 +0000
Message-ID: <142372.c963370198@nixpkgs.nixlore.dev>
In-Reply-To: <142372@nixpkgs.nixlore.dev>
References: <142372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142372#issuecomment-963370198
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @evanjs oh well that make sense 🤣
> 
> maybe it would be good if the other package would get renamed to qscintilla4

I agree; `python` -> `python2` is one thing, but from what I've seen, the Qt ecosystem on nixpkgs right now is probably better off defaulting to Qt5.  No idea what/if that would impact, if anything, though.

Also unsure how best to reference `qscintilla-qt5` in this case.

`qscintilla = libsForQt5.qscintilla` in `top-level/all-packages.nix` and import/add `qscintilla` to `nativeBuildInputs`?
Import `libsForQt5` and add `libsForQt5.qscintilla` to `nativeBuildInputs`? etc.
___
Also:
`QScintilla` has been added to Linux/macOS builds on the `develop` branch via https://github.com/Bionus/imgbrd-grabber/commit/cb968b042d64363aa3d3834bddee55d82b023bc4
So we should have feature parity once this is merged

Save maybe breakpad support (see: https://github.com/Bionus/imgbrd-grabber/blob/89bf97ccab3df62286784baac242f00bf006d562/src/gui/CMakeLists.txt#L5)
