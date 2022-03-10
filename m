From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-utils pulls inkscape to the system
Date: Thu, 10 Mar 2022 20:30:19 +0000
Message-ID: <163590.c1064475909@nixpkgs.nixlore.dev>
In-Reply-To: <163590@nixpkgs.nixlore.dev>
References: <163590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163590#issuecomment-1064475909
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the output of `nix why-depends --all --precise -f ~/Projects/nixpkgs mate.mate-utils inkscape`, it probably gets picked up by [`hicolorIconThemeHook`](https://github.com/NixOS/nixpkgs/blob/b3b026509758cebbaa4e3173c1f1531102b28b64/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh#L7-L9) into `XDG_ICON_DIRS`, which then [`gappsWrapperArgsHook`](https://github.com/NixOS/nixpkgs/blob/b3b026509758cebbaa4e3173c1f1531102b28b64/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L18) puts to `XDG_DATA_DIRS` inside `gappsWrapperArgs`.
