From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Mon, 02 May 2022 15:56:38 +0000
Message-ID: <167025.c1115063074@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1115063074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding GNOME, there two more potentially problematic changes:

- adwaita-icon-theme removed majority of non-symbolic (colour) icons, which can make apps look [inconsistent](https://gitlab.gnome.org/GNOME/evolution/-/issues/1848) and in the worst case even make them unusable or crash (so far I have only encountered that in [Meld](https://github.com/NixOS/nixpkgs/pull/171273)). Probably something to note into ZHF.

- webkitgtk 3.36.0 does not render HTML on some systems e.g. [in Evolution](https://github.com/NixOS/nixpkgs/issues/168645), [gnucash](https://github.com/NixOS/nixpkgs/pull/170070), we need to check if 3.36.1 fixes that. Though that update breaks [tests of liferea](https://github.com/NixOS/nixpkgs/pull/170538#issuecomment-1114595744). And there is also [this issue](https://github.com/NixOS/nixpkgs/issues/169201), which might require us to switch back to wpe renderer. I would really appreciate if someone could help with webkitgtk maintenance, as I currently lack time for that.
