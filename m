From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape missing icons
Date: Sun, 30 Apr 2023 15:05:59 +0000
Message-ID: <228730.c1529046084@nixpkgs.nixlore.dev>
In-Reply-To: <228730@nixpkgs.nixlore.dev>
References: <228730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228730#issuecomment-1529046084
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is possible by copying e.g. the adwaita theme in a hicolor folder (the hicolor theme being the fallback theme), and add this folder in XDG_DATA_DIRS in inkscape's wrapper, last in the list to be sure that we pick it when no better alternative exists. Am I missing something?

You are right, I forgot that the hicolor fallback is enforced and thought the themes had a different directory layout but that does not seem to be the case (any more). So we would only need to get rid of Adwaita’s `index.theme` file and replace it with `hicolor`’s one. Then only the size concern remains.

> Actually we don't even need to move the theme to hicolor, it seems that unthemed icons (not contained in any theme, so I guess at the root of icons/?) are loaded as a fallback, so adding the icons/adwaita folder might be enough.

Yeah, unthemed icons are direct children of `icons/` and `pixmaps/` directories under `XDG_DATA_DIRS`. (Plus some other directories.) If you wanted to do this, you would need to change the directory structure (move all icons into `icons/` directory) and presumably would not be able to use GTK icon cache.

If unthemed icons are loaded as a fallback will depend on whether `LookupIcon` or `FindBestIcon` method from the spec is used. Only the latter falls back to unthemed icons. Although, I guess, implementations can probably decide to fall back on unthemed icons even for the former.

> That beeing sayed, I'm not sure to understand why the current fix works: if the current theme (and parents) do no contains the icon, the only fallback seems to be unthemed icons, i.e. outside any theme folder and directly at the root… and I guess adwaita does not contain such unthemed icons, no?

Yeah, no unthemed icons in Adwaita. What icon theme do you have selected in theming page of Preferences?
