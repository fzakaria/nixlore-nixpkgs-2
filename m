From: "tewkanz" <tewkanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentabletdriver package crashes due to missing GSettings schema path
Date: Tue, 02 Aug 2022 23:37:33 +0000
Message-ID: <184652.c1203321472@nixpkgs.nixlore.dev>
In-Reply-To: <184652@nixpkgs.nixlore.dev>
References: <184652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184652#issuecomment-1203321472
X-GitHub-Login: tewkanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I updated my overlay to only include ``nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.glib ];`` without messing with ``makeWrapperArgs`` based on what's done in the inkscape package, and that seemed to be enough as well. Inkscape uses uses ``wrapGAppsHook`` as well, though it doesn't list ``gtk3`` as a dependency at all.

For reproduction, it might be worth mentioning that I'm not using gnome, so I probably don't have the schemas in my XDG_DATA_DIRS by default.
